Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382546;
	b=IcUaKA8+iE1sznu8hTPIQryD5+FAvJ8O2o1pPAqxSOb8PRWr3Liw1477D993RAd4i4uW
	 zqhoNTtU9o0kQbAM2Lkl+Cz2CsQBR/bstQ8zZfwA3lKRAR+Rv98pnJvtl5zGHj7yhMB0D
	 45AKnx2PFQvd3yVqK59Ke3NnNBgLY7sJZQmH4eC3ds6Yjlp6wbXuyV/MtEuZvYc2wC4Ei
	 iiIYpfrenxL5hhhu2SRas0eFmSgZcZ6oYgWf9CN4y2zUilVJW5HMHTgbmkfExn2olFhcD
	 A/yA+VjB305tyWtLxGgeAGYhnLZ/afEZa8pqqrCU42w51d19Za3uvGi7gbHxR9p3BRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382546;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8BC5banGv4+kOFEnzcV8/nEyaR16oYC9PMMLH8p3ePw=;
	b=fQfKjBKG/KPlej1W232K/BP4mJtiOJIC+kcJZbtntnIMMO7HNiCKSrDfxHLdWBgP8ZMt
	 uYKC4pkyQn+dAM8/fKyE07BkKUfGnhw1c17QVfrn/nv06e999rPC3SfI+dSoqjF2ZQguP
	 +RfqnzHg068EJ/b68zYhOo5akanjI+90Pxczq5MkKP1Jobu175UpH8cH/xDi1KXkNMOU5
	 W9xoRJpqejYLGB2hTQA71ow9udHqcnIqcocY37iwgD9bZkG9v2eWMIoXxj4+W//dEMrA2
	 BwBRbeHQgu4Tqbx0uS+Vd5+/OWRZFYnaBQlFOYEOQwnQzv6PtFqxynknM4CJL3iSRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jWqv0eO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7732E606A32C;
	Fri,  4 Dec 2026 11:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jWqv0eO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7BE01F000C2;
	Fri,  4 Dec 2026 11:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382546;
	bh=8BC5banGv4+kOFEnzcV8/nEyaR16oYC9PMMLH8p3ePw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jWqv0eO9QPXq/kpo1F9muM8uXewr8WeQ8Z1vbJaVXCC5vtB1U1Wxt4IDVMsVlZtOz
	 LkhmcWJFzUme9sxE7D6jtrDbPabm5dT2LGyNSgz5axzuwy0LDYZ8YuPPzW+NnVa6c1
	 hoZBMbfYZM9lCiaR4TvOE4e6OBXkHB7wQyO+MFwQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Liu Chao <liuc63@xiaopeng.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 458/703] Input: goodix - reject a bak_ref length that cannot hold the checksum
Date: Fri,  4 Dec 2026 19:05:57 +0900
Message-ID: <20261204100639.968423488@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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


