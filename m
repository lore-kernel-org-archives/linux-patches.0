Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911836;
	b=m+nR4a2v3vwFVOVrn0x3WZZpuZqH5zGEDzS+wFKH90Eqzfo6amIv+wd+Go1PttlLFBWI
	 0ATRtfBL17Jfu6vBkCFqZby376cWzi7Vy7NWnUfMzpGsxOIul4CG1nwHMZFeYfAfjiCok
	 QrVn8zODGBouGoTy5gbw8wBsErqn4gl691cZHp//M06RTeX78k8/VqCrZ+TWv33YsGci2
	 agmeUGxEVvVMFiekCyXqJCxaesXIspRCY+bOWGVxHuJwxMK7mdGZlEmV8IbOPvJ6KIuLK
	 YKfRYDfSjo4nhVLdlMVmAg4SVrUbwjnAC43MUdkK6hVZOQH9a4HwvexDG/3rqVDsbAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Jm0eqarsiodoDzPIgoWBAzvaD2fBhVCWZmxRap/WIpA=;
	b=Jncp6imbyfOt3j0237CQEwUNHuUnE2tL3Tk4zBsPOjv2dRAMysmIqAhf6UAGp1U93WlZ
	 zg5CB+rgPW5sxgNN5dT6CUZ0lkCYHN3tbsVwjXXxrLcaKBk13FCSuJCVcmcgd5cse4h+V
	 C9Y4HrT2a/BGBkIboy7VQlY+cc2in3O3xvljTSGknH1eu6EXXxNAUrxpsbI0sH7kdHoS8
	 KUdPOmdMfRCe1xG5r3+ZnKrmfXGFAqgwcLG/jV/n4aYMC+xuFGjRn5tpi9FXdUHJJRoI+
	 wiAmxzlxqMRfAM8MFJXDZfdFXcurq8mCAJlXeWMeNnkgGNk7RCj1dZkZzfHWVfB5BzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hPwEH2EY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243B9606A31A;
	Thu, 10 Dec 2026 14:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hPwEH2EY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784B61F0092B;
	Thu, 10 Dec 2026 14:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911836;
	bh=Jm0eqarsiodoDzPIgoWBAzvaD2fBhVCWZmxRap/WIpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hPwEH2EYyrGrh1pSdJHTR7qCLj4h2tjS2Hj1waAl2c9mLGPh/u4op+n4KkeuSJbYN
	 Hwq709ZlwfNdKaEZaPhQEF9zmlOjX0Zsh2g4yJyBPt7FXHH62YNQJsAy5B5CkjavaF
	 V94KWmZKdF3YfmAA9jD5HVys3LraDpNAd6x9tlZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Jiri Kosina <jkosina@suse.com>,
	Ibrahim Zain <zeroxjacks@gmail.com>
Subject: [PATCH 6.18 062/588] HID: logitech-hidpp: Check bounds when deleting force-feedback effects
Date: Thu, 10 Dec 2026 14:32:14 +0100
Message-ID: <20261210134033.634288826@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Günther Noack <gnoack@google.com>

commit e606d8329be1e19b7eb3e0c6c72a73cbbb25ae3d upstream.

Without this bounds check, this might otherwise overwrite index -1.

Triggering this condition requires action both from the USB device and from
userspace, which reduces the scenarios in which it can be exploited.

Cc: Lee Jones <lee@kernel.org>
Signed-off-by: Günther Noack <gnoack@google.com>
Reviewed-by: Lee Jones <lee@kernel.org>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Cc: Ibrahim Zain <zeroxjacks@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hid/hid-logitech-hidpp.c |   15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2505,12 +2505,15 @@ static void hidpp_ff_work_handler(struct
 		}
 		break;
 	case HIDPP_FF_DESTROY_EFFECT:
-		if (wd->effect_id >= 0)
-			/* regular effect destroyed */
-			data->effect_ids[wd->params[0]-1] = -1;
-		else if (wd->effect_id >= HIDPP_FF_EFFECTID_AUTOCENTER)
-			/* autocenter spring destroyed */
-			data->slot_autocenter = 0;
+		slot = wd->params[0];
+		if (slot > 0 && slot <= data->num_effects) {
+			if (wd->effect_id >= 0)
+				/* regular effect destroyed */
+				data->effect_ids[slot-1] = -1;
+			else if (wd->effect_id >= HIDPP_FF_EFFECTID_AUTOCENTER)
+				/* autocenter spring destroyed */
+				data->slot_autocenter = 0;
+		}
 		break;
 	case HIDPP_FF_SET_GLOBAL_GAINS:
 		data->gain = (wd->params[0] << 8) + wd->params[1];


