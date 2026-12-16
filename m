Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439242;
	b=IlNOE6THOm5B+KYFoF5suD/zUZzFmiwwYy9oZRtPQuaKwJzJYxHRRsyY8MDq4i3iTrHy
	 g8yIYtxCCKVMpY0f84R+NOXet4zMYcuM/HNEN2G99SZ/Tqq0pqZdPxozzoi85+MlgfBCZ
	 3Oz1IgGZub2mRDIKUODZsxrap7fIh7nbfWty3rqmqBz2hqzBRE84kMGBu9UFTuRe32z75
	 8zCx2dwvtFEgnQfg1j4taxi2BKrWOuaF52MQA76C6qv1ecM/klMMInjJc00vxhsqRaNO9
	 pNQ+r/mJT6NQfwJXZAosw9dPfx1LI/Me/2yTAzfu2Emd6vBl75b2H1KaZWZluS84IuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qHz0iOHMpgIMOAwNym0GiFRPPEd4DXQgNmjBFmYh/s0=;
	b=cS5kiBw9qYTRoDYIvilNgqDtavO/c8Ta9W50co17PfV21BYjDKYP+9/ZIMFXXOS9jCYp
	 Ac2cqwk6n9l3NFNir07x95syfy9OeEmh63P8P9Txn9guE7fIiqyyQFj71ArzbGUFNmsEt
	 9JSG+cqRxIrM/ag+R19SlsKDRZ16oarBwt7bcagSQoXsTd/hzCBzUcIojtilgpoIHpR4G
	 Pa8W7Hv0N6LtjANjooJ1ZsrPLMvLHuzcK42kjLsX4sMPc4AQYmgs3iP60cbxpYFwT1oAM
	 E4pxa6U2qj+sKrEqLovH+u1BI3vcokPbVv43kFYgJ6jLJ2MT0qYvxPz1cgc/3WaTOng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0qxiCMXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC15606A322;
	Wed, 16 Dec 2026 16:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0qxiCMXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 603211F01566;
	Wed, 16 Dec 2026 16:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439241;
	bh=qHz0iOHMpgIMOAwNym0GiFRPPEd4DXQgNmjBFmYh/s0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0qxiCMXTUlrtDZ+OR8uClHgMbX/Ssoo9J0mBRZ4bPmYEnXRXEl9DBbemBOQkcjVdU
	 ZAjUmY2N89Rtylx0a2PJkWh3gySfd9SVk+GXc17x0cBtGZiDmMEyFO8eUVHgBLCDBr
	 oEJHO20WcFGa8KRfVX2gEsLG/JWfMF9i1WxIFphA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Farrell <kaf@nwlink.com>,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>
Subject: [PATCH 6.18 626/986] usb: gadget: f_uac2: prevent invalid bInterval auto-selection
Date: Wed, 16 Dec 2026 15:48:05 +0100
Message-ID: <20261216145343.908666241@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -728,11 +728,11 @@ static int set_ep_max_packet_size_bint(s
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


