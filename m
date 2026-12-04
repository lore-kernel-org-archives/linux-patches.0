Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385491;
	b=fGl66oMCrZw4HwN9Ge5tAkI4N7nl+DmBK++4SbISclx4LY5YqjxsVMGX+bJpN/Iv126p
	 uZPIeoFolNnbyR0j5Zeq5zf1rDJaG51K+FLXEVzB0cci28IYCIHHS+eCgycKSrq/g2KYh
	 x9ZKudifqC06TzOKjtY7Dw424+FQ6qOI39Ck/lp8/K3zWa9+GoqQssCu0KJef7QMoJwa/
	 nkqD/QQJe/tnrpVzvzTKLPy4bFS27ICd8OTG/Ypd/mDzqGzrb2ybzHt7TbHrjhZgRMX91
	 /f0ce5KEMlyhqlKBfZB+J543Kp8q9Pse3KRCN6sfanvvad8exCXAzcYamnx2sJBxZVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6Ydr2NIXxwoOOnfpWvcQFmmE1O7SryE0mv+NE0V7b/A=;
	b=rM8nyDGjblcwDO42LfUhHH0nEnl1cbR67lmyS7pUpGA6sD7Zg7QEc2wb1BeHmrHlhH79
	 EvWl/pxHF4yLBxGsr1Wb/xfbJ6xRbPGvmiqJASZzmCp5JHopN3rxEX0nLKAlCDdqLpuq1
	 d9scxjb4JZfYFR02ETWRGfv3UPkPTd3rmtK6TIv37vb3pfn4KWrKNgPgacCzqv5ctJ8tl
	 xstMisJvRR9NZnuAs557PeiurJSAbQGPX5c/+ThUorUhMKvKXZY9LqjXzo4MGRX4fhcAp
	 iyEH8U2Z9JNZkqlI+k2wHgD2HI3e3pHdHRnbq88SUW6MAEg5+SF24xxcwkoAmkPySGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dsUGQPrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACE92606A689;
	Fri,  4 Dec 2026 11:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dsUGQPrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 234111F00A22;
	Fri,  4 Dec 2026 11:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385491;
	bh=6Ydr2NIXxwoOOnfpWvcQFmmE1O7SryE0mv+NE0V7b/A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dsUGQPrGY34MekqpLZdAmvyw52dnHDDZas8VPOtFTYc9nCigKgElGBw+hux7lTECV
	 b+7CYQSZbVudeM3WZFJztCu6lf9wLOZ1fV/q60EhvT6lhsxBaYD4XPOgcMG0cQjnAg
	 SJ7NgAOVXXc0L1aU7hWcVDZkrFzRDg41mxP+H4pQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Subject: [PATCH 6.6 0574/1167] wifi: ath9k_htc: do not start ANI before the first channel is set
Date: Fri,  4 Dec 2026 19:00:01 +0900
Message-ID: <20261204100717.003741226@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

commit dda63dd136ba2bc3b297079b190ac81a0aea40ae upstream.

ath9k_htc_add_interface() starts ANI for the first AP interface, before
any channel is configured. The per-channel calibration data only gets
attached by the first ath9k_htc_set_channel() that is not a fast
channel change, and that same call cancels the ANI work a few
milliseconds after add_interface, so normally the work never runs.

When the bring-up stalls for more than the 100 ms ANI poll interval in
between, it does run, and ar9002_hw_per_calibration() records the IQ
calibration result in the calibration data that does not exist yet:

  Unable to handle kernel NULL pointer dereference at virtual address
  00000008
  PC is at ar9002_hw_calibrate+0x1f8/0x570 [ath9k_hw]
  Workqueue: phy0 ath9k_htc_ani_work [ath9k_htc]

Seen about once per thousand AP starts with an AR9271 on a Cortex-A5
board that starts hostapd while still booting; a 500 ms delay after
add_interface reproduces it on every start. The crashed work never
completes, so the next cancel_delayed_work_sync() blocks for good.

Drop the start; it has nothing to calibrate against and is cancelled
anyway. The TSF adjust bit that shared its condition is now set for
every AP interface, which is harmless: the next reset applies it. The
next patch starts ANI once the interface beacons.

Fixes: a236254c35f0 ("ath9k_htc: Add ANI for AP mode")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Link: https://patch.msgid.link/20261005072209.4101009-2-mehmet.fide@gmail.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/ath/ath9k/htc_drv_main.c |    5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

--- a/drivers/net/wireless/ath/ath9k/htc_drv_main.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_main.c
@@ -1098,11 +1098,8 @@ static int ath9k_htc_add_interface(struc
 
 	ath9k_htc_set_opmode(priv);
 
-	if ((priv->ah->opmode == NL80211_IFTYPE_AP) &&
-	    !test_bit(ATH_OP_ANI_RUN, &common->op_flags)) {
+	if (priv->ah->opmode == NL80211_IFTYPE_AP)
 		ath9k_hw_set_tsfadjust(priv->ah, true);
-		ath9k_htc_start_ani(priv);
-	}
 
 	ath_dbg(common, CONFIG, "Attach a VIF of type: %d at idx: %d\n",
 		vif->type, avp->index);


