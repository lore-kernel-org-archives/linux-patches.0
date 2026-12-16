Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443688;
	b=rkNQQyGox4TQ8LMAaY4/9JNRITRslVCDTQS8bK13zAmb1SJu5ZF17hV/ewETTTIF4tPE
	 FOHVD23JxEv56LrawGvy0MwHtecm/tXCDNCLOHoBXUH/2WmVU/gYBoneBLTq5/J0IXoNp
	 xt32+PVeE/hspOrzc6RjFwCQ8BVLU821oCJCguMxv4zTj2wP8HanOvb4Xyivezc89bop4
	 t98CN/+3zsUrvPzN8DsxVUSNrhthFCpIfAmoW3b84mFG1pilHjE2EGk0Gs5W5GQSLodJq
	 85fGhQG+eNKaitTn6NGTos20SSIuQlL9Epew1mtYkZ5Y1NeGMa5ZJeZfPoiFiLEvL4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z1AaN4AFstuzc6ZdZMJ32LGAwYTjujXM+cwAygKUQeo=;
	b=D6kD1hGCjwOsFNmlzhwO9K2w3NKIyp6Edqs+2FhOpy0dwexJb+XPv+WzVakpDcG/oUDK
	 Wiu91CLFSutMS7G00HjTfJanOxHaLrxARxrm8FO1DwsLZIDWuS9wQAt8q/L0sK88Y8sNi
	 MCP8t66RIHMuKFl3q3EksGKmQyrvwlMRMQNl4CxjY0xNIRir+kAro3Qxn7uvw+1JCvIP+
	 Tsf3H4LdBujAgdhGn4IanvpPwO3fUfmYK/RPHCguihBCj9TIjlRBD0f3Ooc4ku7IJPLBg
	 4BVavRUSc/Sy8JPjNkBuR/l20OYYbaSQcCSRwyij091oxxyOgb2EMxTbCTwnvbjQkBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Er2XfmOP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BE9606A31D;
	Wed, 16 Dec 2026 17:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Er2XfmOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF441F00936;
	Wed, 16 Dec 2026 17:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443688;
	bh=Z1AaN4AFstuzc6ZdZMJ32LGAwYTjujXM+cwAygKUQeo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Er2XfmOPk1jzgADUfsZZblNxcqP7jmMcDALJu+YutBAcz2Ry1cL5zeLhrBbdcUxud
	 J13NHA5YRBneKKZ5DF9aqqYNA2ZVCNPefdI8prmakzmnuEGl9bDHuCVW+8/ZyvJNkL
	 dppy3krSxZIlz63Jkgb1KoRhcPrTFHL/jN2tcGRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Farrell <kaf@nwlink.com>,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>
Subject: [PATCH 6.6 474/631] usb: gadget: f_uac2: prevent invalid bInterval auto-selection
Date: Wed, 16 Dec 2026 15:50:50 +0100
Message-ID: <20261216145306.667767587@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Kyle Farrell <kaf@nwlink.com>

commit d44e9ddadf4ef9a8ee72da8350d3f3cdef1830b0 upstream.

When p_hs_bint or c_hs_bint is 0, the driver selects the largest
bInterval from 4 down to 1 for which the required bandwidth fits the
maximum packet size. The original implementation intends to keep
bInterval at 1 when required bandwidth exceeds the single-packet maximum,
but the search loop instead decrements bInterval to 0 in that case.

A bInterval of 0 is invalid for an isochronous endpoint. A Linux host
reports it and substitutes a default:

  usb 3-8: ... endpoint 0x1 has an invalid bInterval 0, changing to 7

Stop the search at bInterval=1. Maintain existing clamping of
wMaxPacketSize and warning about possible data loss when the required
bandwidth cannot be accommodated.

Fixes: 355a05dc8367 ("usb: gadget: f_uac2: Optionally determine bInterval for HS and SS")
Signed-off-by: Kyle Farrell <kaf@nwlink.com>
Cc: stable <stable@kernel.org>
Reviewed-by: Neill Kapron <nkapron@google.com>
Link: https://patch.msgid.link/20261028222800.782988-1-kaf@nwlink.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_uac2.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/usb/gadget/function/f_uac2.c
+++ b/drivers/usb/gadget/function/f_uac2.c
@@ -741,11 +741,11 @@ static int set_ep_max_packet_size_bint(s
 			bint = opts_bint;
 			max_size_bw = get_max_bw_for_bint(uac2_opts, bint, 8000, is_playback);
 		} else {
-			/* checking bInterval from 4 to 1 whether the required bandwidth fits */
-			for (bint = 4; bint > 0; --bint) {
+			/* select the largest bInterval that fits, or 1 if none fit */
+			for (bint = 4; ; --bint) {
 				max_size_bw = get_max_bw_for_bint(
 					uac2_opts, bint, 8000, is_playback);
-				if (max_size_bw <= max_size_ep)
+				if (max_size_bw <= max_size_ep || bint == 1)
 					break;
 			}
 		}


