Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434981;
	b=xg2TUmLYVaf4AvBGXDKegfBFXvccgXFLGfoPahR2CMCGS7MvkhuHshYtGAqTgIeESbG6
	 a4GCuunaivkCbb5gElakqVlh/6ka5gQfBR6fRMDtRV1seBS+i72OLVHlzPLVqL9e4p8FJ
	 n7xLK8KBs/xk8FtjEweS4qFLq8yN9etSvBToCEN+9bBmCnIyMf68ZDMekVhJxDIKoPtN0
	 5Bun0r6xqTdcQEIfkPmnyORr8lRJExx8RiYZs5AS16q8tGTETESiEd4YNXaa5Gfqdbgke
	 fMScDgcMaS/s67mjpxrPK0bHxMMMwmwdqusRnz64v9OGATH9iBpSZ81at79g1wgPlqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zjk1iNKkQAQQ1auCKW2RCOxcawSyCK9NoDkIim4/1LU=;
	b=lrscmqurNeJu6VC1o/PBTcNT9gT5Q0sfiKvd0IGN0WKbTE6nQHas873oTNtXsVGX5XkY
	 zMZvxJDX0yvFG1vcVHHZYr9yxYd4SRST0RbVpPDBooKiUrA2nch6QqrS8tqnbUpevlH+k
	 b7bfqQgCrk8SkRFyVsv+SwUIvK74MgEI6j4hWvbFRQxHSF01HZAnm07pGpHHjrm2soxOc
	 i5Ih+fTj07MzSVhQuyVQ4QnyaJS2KcFVsmVeN1YwDzLYrc36eHrg8E5HpikMCqNNbyGFt
	 RBEGQoIa38qD37Ot27o1RBUD8PgjWp5ChXjRzlAvlWb0g8SzWMtziPyVuZvDLds4hFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMIsYNlL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6F2606A31D;
	Wed, 16 Dec 2026 15:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VMIsYNlL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540EC1F00936;
	Wed, 16 Dec 2026 15:29:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434980;
	bh=zjk1iNKkQAQQ1auCKW2RCOxcawSyCK9NoDkIim4/1LU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VMIsYNlLmdCnWyzlK4ADWgC2CKt7vEibnU7XQoJQbwkbwrWoBQeSRca/aMozpH+nr
	 6Foq5eB1gBOoqnhoT2x6+NNrnpsNDrJCbqM1DzB92tCNm4d5A6E6tzcCTHNGJoHKLw
	 HzxmkBQmUVy8BRXmc/cPieYB/NNsuq9aldI9f6Qs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeremy Bryan Smith <helamonster@gmail.com>,
	Zhang Heng <zhangheng@kylinos.cn>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0499/1124] ALSA: hda/realtek: Fix mute LEDs on ThinkPad X1 Carbon 6th
Date: Wed, 16 Dec 2026 15:44:00 +0100
Message-ID: <20261216145354.980513744@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhang Heng <zhangheng@kylinos.cn>

commit 715cab5c2b0a4bc8da0799b67993fdf6d7bc6a10 upstream.

ALC285_LENOVO_DAC_RENAME is not chained to ALC269_FIXUP_THINKPAD_ACPI,
so the vendor fallback that registers the mute LEDs is skipped.  Chain
it to restore the LEDs.

Fixes: 108704eecab9 ("ALSA: hda/realtek: Rename Line Out control to Headphone on ThinkPad X1 Carbon 6th")
Cc: <stable@vger.kernel.org>
Reported-by: Jeremy Bryan Smith <helamonster@gmail.com>
Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2174970
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261126100731.903504-1-zhangheng@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/hda/codecs/realtek/alc269.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7272,6 +7272,8 @@ static const struct hda_fixup alc269_fix
 	[ALC285_LENOVO_DAC_RENAME] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc285_lenovo_dac_rename,
+		.chained = true,
+		.chain_id = ALC269_FIXUP_THINKPAD_ACPI,
 	},
 	[ALC287_FIXUP_YOGA9_SPEAKER2_TO_DAC1] = {
 		.type = HDA_FIXUP_FUNC,


