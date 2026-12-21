// SPDX-License-Identifier: BSD-2-Clause-Patent
#import <Foundation/Foundation.h>
#import <VideoToolbox/VideoToolbox.h>
#include <atomic>
#include <cmath>
#include <cstdio>
static const int W=640,H=384,N=6;
static CMSampleBufferRef samples[N];
static std::atomic<int> encoded{0}, decoded{0},wrong{0};
static void enc(void*,void*,OSStatus s,VTEncodeInfoFlags,CMSampleBufferRef sample){
 if(s || !sample || !CMSampleBufferDataIsReady(sample)){wrong++;return;}
 int index=encoded++;
 if(index<N)samples[index]=(CMSampleBufferRef)CFRetain(sample);
}
static void dec(void*,void*,OSStatus s,VTDecodeInfoFlags,CVImageBufferRef p,CMTime,CMTime){
 if(s || !p || CVPixelBufferGetWidth(p)!=W || CVPixelBufferGetHeight(p)!=H || CVPixelBufferGetPlaneCount(p)!=2){wrong++;return;}
 if(CVPixelBufferLockBaseAddress(p,kCVPixelBufferLock_ReadOnly)){wrong++;return;}
 auto b=(unsigned char*)CVPixelBufferGetBaseAddressOfPlane(p,0);
 auto step=CVPixelBufferGetBytesPerRowOfPlane(p,0);
 if(!b||std::abs(int(b[step*100+100])-60)>12||std::abs(int(b[step*100+500])-185)>12)wrong++;
 CVPixelBufferUnlockBaseAddress(p,kCVPixelBufferLock_ReadOnly);decoded++;
}
#define TRY(call) do{OSStatus s=(call);if(s){printf("failure line=%d status=%d\n",__LINE__,int(s));return 2;}}while(0)
int main(int argc,char**argv){@autoreleasepool{
 setbuf(stdout,NULL);
 CMVideoCodecType codec=argv[1][0]=='h'?kCMVideoCodecType_H264:kCMVideoCodecType_HEVC;
 NSDictionary *attrs=@{(id)kCVPixelBufferIOSurfacePropertiesKey:@{},(id)kCVPixelBufferPixelFormatTypeKey:@(kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange)};
 NSDictionary *spec=@{(id)kVTVideoEncoderSpecification_RequireHardwareAcceleratedVideoEncoder:@YES};
 VTCompressionSessionRef c=nil;
 TRY(VTCompressionSessionCreate(NULL,W,H,codec,(__bridge CFDictionaryRef)spec,(__bridge CFDictionaryRef)attrs,NULL,enc,NULL,&c));
 VTSessionSetProperty(c,kVTCompressionPropertyKey_RealTime,kCFBooleanTrue);
 VTSessionSetProperty(c,kVTCompressionPropertyKey_AllowFrameReordering,kCFBooleanFalse);
 TRY(VTCompressionSessionPrepareToEncodeFrames(c));
 for(int i=0;i<N;i++){
 CVPixelBufferRef p=nil;TRY(CVPixelBufferCreate(NULL,W,H,kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange,(__bridge CFDictionaryRef)attrs,&p));
 TRY(CVPixelBufferLockBaseAddress(p,0));
 for(int plane=0;plane<2;plane++){
 auto b=(unsigned char*)CVPixelBufferGetBaseAddressOfPlane(p,plane);
 size_t step=CVPixelBufferGetBytesPerRowOfPlane(p,plane);
 for(int y=0;y<(plane?H/2:H);y++){
 memset(b+y*step,plane?128:60,W);if(!plane)memset(b+y*step+320+i,185,W-320-i);
 }}
 TRY(CVPixelBufferUnlockBaseAddress(p,0));
 TRY(VTCompressionSessionEncodeFrame(c,p,CMTimeMake(i,30),CMTimeMake(1,30),NULL,NULL,NULL));
 CVPixelBufferRelease(p);
 }
 TRY(VTCompressionSessionCompleteFrames(c,kCMTimeInvalid));
 CFBooleanRef hw=nullptr;
 TRY(VTSessionCopyProperty(c,kVTCompressionPropertyKey_UsingHardwareAcceleratedVideoEncoder,NULL,&hw));printf("enc HW=%d\n",hw&&CFBooleanGetValue(hw));if(hw)CFRelease(hw);hw=nullptr;
 VTCompressionSessionInvalidate(c);CFRelease(c);
 printf("%s encode callbacks %d/%d\n",argv[1],encoded.load(),N);fflush(stdout);
 if(encoded!=N || wrong)return 3;
 VTDecompressionSessionRef d=nil;
 VTDecompressionOutputCallbackRecord rec={dec,NULL};
 NSDictionary *ds=@{(id)kVTVideoDecoderSpecification_RequireHardwareAcceleratedVideoDecoder:@YES};
 printf("start decoder\n");
 NSDictionary *dst=@{(id)kCVPixelBufferPixelFormatTypeKey:@(kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange)};
 TRY(VTDecompressionSessionCreate(NULL,CMSampleBufferGetFormatDescription(samples[0]),(__bridge CFDictionaryRef)ds,(__bridge CFDictionaryRef)dst,&rec,&d));
 TRY(VTSessionCopyProperty(d,kVTDecompressionPropertyKey_UsingHardwareAcceleratedVideoDecoder,NULL,&hw));printf("dec HW=%d\n",hw&&CFBooleanGetValue(hw));if(hw)CFRelease(hw);
 for(auto x:samples){VTDecodeInfoFlags flags=0;TRY(VTDecompressionSessionDecodeFrame(d,x,kVTDecodeFrame_EnableAsynchronousDecompression,NULL,&flags));}
 puts("queued");
 TRY(VTDecompressionSessionFinishDelayedFrames(d));
 TRY(VTDecompressionSessionWaitForAsynchronousFrames(d));
 VTDecompressionSessionInvalidate(d);CFRelease(d);
 for(auto x:samples)CFRelease(x);
 printf("%s decode callbacks %d/%d errors %d\n",argv[1],decoded.load(),N,wrong.load());
 return (decoded==N && !wrong)?0:4;
}}
