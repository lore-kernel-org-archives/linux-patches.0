Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917866;
	b=yCbd3QSDmv/6UQ+MB0HfH72QoItPi42cSpRy5KX7pMkQLKiI1iG5PJmTMTdf41Mkk/Ba
	 48DsCHvledCef5euHphddevW+/UM2Iy5xcAO8aso9cVQePoVGh3QfEuZ437Ol5J0dpPQz
	 USMHVkayjyigefyXzL65c33SwvoHQm7OvBzn7CqmoVoZRGujWtaRxtJYIwVQeCdf6H6qE
	 GG7brZ+hI/NW0qTLVTvt4ujLHwOxifigjCXnO7mq/fK9wn/2s4ZNvTDKmMbzZZ1WViTsX
	 h1v83sEqnbUpzC5V+JtBDlU4ZKIPD0JoYqJQVdy+N1O3CnxLEMBid/f5ytMwBgI9/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917866;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AHSOmxlg/ar8flDBpA0X6k/FzbuLZSXF6E8ZEfWn1Zg=;
	b=dCAgRxipxDvoiG9qboT1GgN42jOccUdkRJKnpICvWFm+NV2rzb1lINH7XxsMGL98cZNz
	 5kaEDueQUjgI0HYcpqmJpmPMYcANsoyTBGJhgM9aooi7rvPScO6WBHkB4StSDnvX+CEPJ
	 mB18VhMxadzPo1fHQUDAfZIlK4URf+yqN++U9FsWN9wsKjPZUzaP+fea7/egsYG2G74Gp
	 ShnxnNrms65jxrBGd/jludMYVeHjjL8oExKnIuT00CNkbcJ9w2bXKEbbvKcX831afheso
	 41i4wTPmCLVT32Bo8Cxril+xX7FePchpa5oqWvMfEFHLGE8bMEWY9p5nWKjYGw+4VXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cRCt0+Fj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA23606A31A;
	Thu, 10 Dec 2026 15:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cRCt0+Fj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2081F0092B;
	Thu, 10 Dec 2026 15:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917866;
	bh=AHSOmxlg/ar8flDBpA0X6k/FzbuLZSXF6E8ZEfWn1Zg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cRCt0+FjTS4GFl+LgcI+X5WiAAUWbb3hq4CB7Yh9phd30qqXvAIXrqZItKHUun0Bz
	 VEOTcDWS6LqR1Ms9UmBE4V6M76539LC+zdW2UIPqF8vEJd4lpeSFxzgmlZtjbxPqUx
	 UoEjJZwjsMYDLlgtxM678Tyobs5a0go0NnIfIkOc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 381/443] HID: logitech-hidpp: Check bounds when deleting force-feedback effects
Date: Thu, 10 Dec 2026 14:39:44 +0100
Message-ID: <20261210134030.216904276@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Günther Noack <gnoack@google.com>

[ Upstream commit e606d8329be1e19b7eb3e0c6c72a73cbbb25ae3d ]

Without this bounds check, this might otherwise overwrite index -1.

Triggering this condition requires action both from the USB device and from
userspace, which reduces the scenarios in which it can be exploited.

Cc: Lee Jones <lee@kernel.org>
Signed-off-by: Günther Noack <gnoack@google.com>
Reviewed-by: Lee Jones <lee@kernel.org>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
[ sashal: Adjusted the hunk to match a comment spelled "destoyed" in this tree, since the upstream diff expects "destroyed"; the new bounds check on slot is identical. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/hid-logitech-hidpp.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/hid/hid-logitech-hidpp.c b/drivers/hid/hid-logitech-hidpp.c
index 741be3c1fe5b4..90d172bee089f 100644
--- a/drivers/hid/hid-logitech-hidpp.c
+++ b/drivers/hid/hid-logitech-hidpp.c
@@ -2285,12 +2285,15 @@ static void hidpp_ff_work_handler(struct work_struct *w)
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
+				/* autocenter spring destroyed */
+				data->slot_autocenter = 0;
+		}
 		break;
 	case HIDPP_FF_SET_GLOBAL_GAINS:
 		data->gain = (wd->params[0] << 8) + wd->params[1];
-- 
2.53.0



