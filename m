Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445338;
	b=iJjSU7bahdh+620a7chIHLhC5eyPP6ti3lb28qtv0aLKIx59yCQMVmPmBlAyEOs88iI0
	 GAcE9nLkoPRnN4K1X9ziAVAKLuPv2m6fOK6KsmTVTbEAOG8B5xOOMLr99IaHEsBxF4lnQ
	 D7eRFssFssLUd2P+HlRRUXhhH/Artz17hXeiHRLNwRB+psdo1DBV2KXKvl5Od1Ur0qovP
	 ix6kbyW3gysmzRhrrYf1GHSjz+8g4bSxSIKO+8mLYA/bNbXNIUU5kf8QA08Su7IaE5XZV
	 TKg30NFuMk9Hkqpw7jEAAdfFQ48rxe+u7NToE3TsNhN3ov4rcfEP9LuOBPelVsg2pfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=McKzAuieGaHWsMYmfdLMGIIzln3oRFt2WYD8alDP5j8=;
	b=t/HVyMYRHpiLBnaW+6yr8q6oyvRQPKy+Gs9ukXQEmO2fbsq7OLPqWGSdFEVXhMU9jp0U
	 GqeGfRHON5YlSjJDJbUUTCR8PfpKO7PvqNhTDbi18tf/bh5pd6iFDlvp2JfJQzMAXFNeH
	 UM27LfA6R8Mf69tcULoT4VjRYaN9QvQep+rEAOYI//Nw0Mx3a4Fzo4NgNyeFIlSYXnqs4
	 SQbqc6GcMBaJDED2eLCBsvduoT6jma8rm5esn6QrSQI5mn0gDQ76JClLlqd67kviXsjDO
	 R/ESSxOK64q6VGoEV1/kdPmiHY/gSbRC6zJAooNRCkTdiVnNaiFLSffy+XN6LeZFvjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xoIT2Kuv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD5E606A31D;
	Wed, 16 Dec 2026 18:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xoIT2Kuv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 068251F00936;
	Wed, 16 Dec 2026 18:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445338;
	bh=McKzAuieGaHWsMYmfdLMGIIzln3oRFt2WYD8alDP5j8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xoIT2KuvzQd0NBb54syjV3On564afRIWN+S4By786rg18MoLFqj6nPxjf2nmgXdAX
	 sWXUm3ODhu+i+6Daczl3vnzpIh7iCddqfXNoilnG/Rlmc216p1smmfulVSdFpU4JW3
	 Lrrlw3pflwWg56xz475DyesMKGJAuSRE4V7axThA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.1 425/540] usb: gadget: f_ncm: do not notify from ncm_set_alt()
Date: Wed, 16 Dec 2026 15:51:22 +0100
Message-ID: <20261216145258.049523964@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>

commit 597d3babb58720a2fe231138f33808e3aae6597f upstream.

ncm_set_alt() calls ncm_notify() for both altsettings of the data
interface. So a notification is already queued at SET_CONFIGURATION,
when altsetting 0 is selected, and it waits until the host reads the
interrupt endpoint.

The USB 2.0 LPM ECN (section 2.2.2) lets a device answer NYET to an LPM
request when it has data pending for the host, and DWC3 does so. So
when the host loads no class driver, like the USB-IF test tool, the
device never enters L1 and the LPM L1 test fails.

The CDC NCM spec (version 1.1, section 9.2) [1] asks for the
notifications only when the host selects altsetting 1. There the call
is not needed: gether_connect() already calls ncm_open() or
ncm_close(), and both notify. The extra call only restarts the
sequence while the first notification is in flight, so the host gets
two connection notifications before the speed one.

The old ether.c also notified only for altsetting 1, until commit
da741b8c56d6 ("usb ethernet gadget: split CDC Ethernet function")
moved the call out of that branch in f_ecm. f_ncm copied that
pattern.

Remove the call.

Fixes: 9f6ce4240a2b ("usb: gadget: f_ncm.c added")
Cc: stable <stable@kernel.org>
Link: https://www.usb.org/sites/default/files/NCM11.pdf # [1]
Signed-off-by: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>
Reviewed-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20261023-ncm-ecm-lpm-v1-1-d01e81fbf460@leica-geosystems.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_ncm.c |    4 ----
 1 file changed, 4 deletions(-)

--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -926,10 +926,6 @@ static int ncm_set_alt(struct usb_functi
 				return PTR_ERR(net);
 			ncm->netdev = net;
 		}
-
-		spin_lock(&ncm->lock);
-		ncm_notify(ncm);
-		spin_unlock(&ncm->lock);
 	} else
 		goto fail;
 


