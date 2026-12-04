Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386645;
	b=TnWMj8s5mVRQ2fWRUFZAqFqQaTgy8wPf/lAX0tu2CiR6U3I8ewyy8xeavdUXrCGuYlEY
	 1PEvshP91L74azA0cYFX+BpUsezKRtcAn8z7XSgHXrig0p2ceoB5BR5fM/iPVhSIX+X+0
	 /cZSChI+kPKaD0h+KQ4nm1cULeRJC069CSm9h+3I31LZAScA2VRzE0nataxSeWOaF+JcL
	 CozDD6+0tDYz7Q8OLGfWaXAripUHt+hOctMvF1MOZIWuLzGA1XPmXN/IMPHs8UPocvg+h
	 CUyGnUql1S0mJnmaMtrfrAhElePz7AEk371/LJBbcz7rp9jq+Ydd5Jh6ygCfF1wCOLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=12r2BNvBWrw4ReEOObpMhHoBHvFdxsU/BCO9cX+RlqA=;
	b=zRlRaG0qo7/Mi4Ygs+Q2DRPBe+nDFlAX+O9HP2xC20q9J1TVZJorLM4aRXuCGy9T7Hi4
	 wsj4hNgDfnrRyJJEP06dM4XOPBzdOBSAq3vI2mZMc+ksQahxxWKLOPNTEC5RB9MDNgHNj
	 MN7oJ52K1I9Pug685uquv5g4BoD8KXA8zi5hFCKcAxtIyjhcfEDmnC37q8MsEEvSnIRWp
	 VtuxRnofKZEGf/7pTemyNCgpVU2f2ZGDQlXy+G0sEbm4RiZ0qAwT2SM1sEkm8UJqsmImO
	 F0m+U7re5GDBWebPDsxdOk4ol+8k0pAgmjxEjIy8lKIpeppu+OxgadMgibUDEKGHLUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tGS3EOh8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC50606A322;
	Fri,  4 Dec 2026 12:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tGS3EOh8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAD351F000C2;
	Fri,  4 Dec 2026 12:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386645;
	bh=12r2BNvBWrw4ReEOObpMhHoBHvFdxsU/BCO9cX+RlqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tGS3EOh8URwum46+kq9Eu7ywyPeQW4yAfHT4wD/bQdrD5bbvaeR5vLViLtKZ2LIMw
	 9XzclGiepPIBtj1il6mOKSjdLP03+bau5SQBTzhLeSLkxu80/xXb1pJgE7vB9AMp5R
	 h8v1vHU6GH6evklL5b2kIKhX1MzoHq/Djc/C+IHw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 1052/1167] Input: goodix - reject a bak_ref length that cannot hold the checksum
Date: Fri,  4 Dec 2026 19:07:59 +0900
Message-ID: <20261204100729.597297369@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Liu Chao <liuc63@xiaopeng.com>

commit b3249e446d47c65dc09611705ad4d0a7587405ac upstream.

driver_num and sensor_num are taken from the touchscreen config.  A
config with driver_num 1 and sensor_num 0 yields a bak_ref length of
0, for which devm_kzalloc() returns ZERO_SIZE_PTR.  That pointer
passes the !ts->bak_ref check and the subsequent
ts->bak_ref[ts->bak_ref_len - 1] = 1 writes before the allocation.

Reject a length that leaves no room for the trailing checksum before
allocating, and skip saving a bak_ref that was never allocated.
Without the second check a rejected length leaves bak_ref NULL while
bak_ref_len still holds the bogus value, and goodix_save_bak_ref()
then writes through the same index on suspend.

Fixes: 09182ed20c04 ("Input: goodix - add support for controllers without flash")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Link: https://patch.msgid.link/20261106075129.3106093-1-liuc63@xiaopeng.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/touchscreen/goodix_fwupload.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/input/touchscreen/goodix_fwupload.c
+++ b/drivers/input/touchscreen/goodix_fwupload.c
@@ -280,6 +280,8 @@ static int goodix_prepare_bak_ref(struct
 		driver_num, sensor_num, have_key);
 
 	ts->bak_ref_len = (driver_num * (sensor_num - 2) + 2) * 2;
+	if (ts->bak_ref_len < 2)
+		return -EINVAL;
 
 	ts->bak_ref = devm_kzalloc(&ts->client->dev,
 				   ts->bak_ref_len, GFP_KERNEL);
@@ -408,7 +410,7 @@ void goodix_save_bak_ref(struct goodix_t
 	int error;
 	u8 val;
 
-	if (!ts->firmware_name)
+	if (!ts->firmware_name || !ts->bak_ref)
 		return;
 
 	error = goodix_i2c_read(ts->client, GOODIX_REG_STATUS, &val, 1);


