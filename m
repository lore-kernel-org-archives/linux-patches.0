Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915094;
	b=f/IK/zZGAFQOxTIMSve2297Jh+OASh451AHR0Ufy86UMWmpILtjhTMIH00dZ4Jkophkc
	 zsAgeoJT3ceqqJKgxluQx3K2lJwQvRD5t1/ibsplB4eUcmXhZro+aokTa01A+jit0ch2+
	 CpEA7GT0NNsqjdA+e0MxMpiZfcpq/nLKKNF7GGFkCjWeVmtO4XsWjyaNZoxOZfxbluAze
	 L9SAgqBVD0UhDLOhD3/VkVA1tl7TSN/UincdCwKcRSTYPvpc2uBTvDC3k9jLPPJYN3sb9
	 WTbIrSBoqiJCD8eA6SYFRmic5Nqsz6J2BlDsbj+VymIp5iWwNyhVP6e9AaObFodb0sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=G6zXw+GoZS5okN/B77jZMZmVJFtAQv5qPIlfxMyVrfk=;
	b=JahQYONSXXxpuSQ7oWiqKBV4heJ3zju5fJ924RQIpnBoUV3+0Oi0v+EzRVPJ+VlGHfxk
	 8/mX5d/mlVSqzT3KjhGGSZ1pP5V6OBmO48kjJyryG25Gh/1lr1Pfg2DK+NTpoOHPxeHp3
	 dbsrITuUwiSK7cNHXmAbrMHN0fnVrD545/q42+bfb/TGy0su8o0/v6hwwm6Z0jfnKXnuI
	 rmXuDe5xo+Zzt63OIBtCRmNgFe8vAhVIbSwuBM3MD5kKDrcCRhSdEy1mXk/12PAISlXwn
	 vlWI3vCcLB8JCbsoGyQ0bkgeFWcfDNa8cidx6YbZXMVcRbOF7cvkSvKHHzAcM11RkKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=muLHgOUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E06606A31A;
	Thu, 10 Dec 2026 15:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=muLHgOUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 596741F00936;
	Thu, 10 Dec 2026 15:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915093;
	bh=G6zXw+GoZS5okN/B77jZMZmVJFtAQv5qPIlfxMyVrfk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=muLHgOUAOnHk7WWeDh0E++R9Qhcpgc00Jcvp9VvpZHbZQHuYuiet3S6MHymNF/Tnm
	 GNkZSO+kZwhQSsh1JLWPlD8ivn1xZ6IZfVx/tHy8rKcWZON4A+E0WE8kMW2t1HNvHc
	 eC4LTiNQwm5NwlQqDOJ4socjUNoDnN67a9SbQXQY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Jiri Kosina <jkosina@suse.com>,
	Ibrahim Zain <zeroxjacks@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 500/592] HID: logitech-hidpp: Check bounds when deleting force-feedback effects
Date: Thu, 10 Dec 2026 14:39:31 +0100
Message-ID: <20261210134044.925497675@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/hid-logitech-hidpp.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 41daa4251164d..9af72ade2c7a6 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2529,12 +2529,15 @@ static void hidpp_ff_work_handler(struct work_struct *w)
 		}
 		break;
 	case HIDPP_FF_DESTROY_EFFECT:
-		if (wd->effect_id >= 0)
-			/* regular effect destroyed */
-			data->effect_ids[wd->params[0]-1] = -1;
-		else if (wd->effect_id >= HIDPP_FF_EFFECTID_AUTOCENTER)
-			/* autocenter spring destoyed */
-			data->slot_autocenter = 0;
+		slot = wd->params[0];
+		if (slot > 0 && slot <= data->num_effects) {
+			if (wd->effect_id >= 0)
+				/* regular effect destroyed */
+				data->effect_ids[slot-1] = -1;
+			else if (wd->effect_id >= HIDPP_FF_EFFECTID_AUTOCENTER)
+				/* autocenter spring destoyed */
+				data->slot_autocenter = 0;
+		}
 		break;
 	case HIDPP_FF_SET_GLOBAL_GAINS:
 		data->gain = (wd->params[0] << 8) + wd->params[1];
-- 
2.53.0



