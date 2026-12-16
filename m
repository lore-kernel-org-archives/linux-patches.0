Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435771;
	b=wkoIgh1Tabhv9SaIFhD4UJMxNGLaIY0JtktG4K25aVHaM7Kv17NiM60UZy4WiYnsgsga
	 Bnftbp21AhfmIOUs4r+wp+shmcp+slyT4+09QwuUPPi4El1txRFbA6u+6slBbeiY/3M0J
	 h82QJPIN99iIpGnDUPK8WQUaNpWMuMjOpZ2btAJhBB85mW9Zi4N3ZyPWlfGV4JZRtzbjE
	 +qqIM2JenKFLwd0QLWD212bevMp2u2Ei+9YGds/LopKPrc5DTeEaZKo/uHbzsIdoeKlrH
	 qysyfAVMoTCswCOIdTVvn6L4IRYNIRwvKrma/k8r5UddR4q0F18bNc63XsyV1NLVjbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JnrSRUuppIeZ5QLYdpZZ+a+B/TYBA/JnoS0BZRAcO9g=;
	b=u0ToNya38GSz1C1ejl1CiRjxBhRkZ67IQzPXniOmwvOEh7yNip7IBDcUsO4/qCVPwUuz
	 Fs//SqBQBxWnW+5mLJ6lONvo04KnmZc3K/K/EkOEdBbBLUXdpTHYLqlwge8cvOaWuRief
	 R/3zXBGM6H6+Iihx9SJJbxYKxqaid0+hUSFwzU70peAU1AZouqkCY4TdfD++BKVKvD0eA
	 50xdffSP7Cm7Ggk3fiH3L2Qran7QUAvorpnOMxQlAAzSNZM+svT/CRAyxXLhUTbekITU6
	 iGOeACNz+ezPBld7/JgMWP5jShp87OTY01VhdzzJzm+9xaTbz6C+1n1i3TM0EsXU0og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U2AlmrFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2993606A321;
	Wed, 16 Dec 2026 15:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U2AlmrFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5347E1F00936;
	Wed, 16 Dec 2026 15:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435770;
	bh=JnrSRUuppIeZ5QLYdpZZ+a+B/TYBA/JnoS0BZRAcO9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U2AlmrFGyD8BM+B8yKSIox43yOyPRGbY4r/1nHDm6vGXpUi8Z7RR5O0sufg1gDmNk
	 2j30G61SligQ3UqFqv7YVfWzB62fLovkbpHG84kUJyUrm1/9EdFxdzUx/Adi9cUGmJ
	 DGosA7qKg1XNFAZC/OSfidb7y4N+Goze5eL8Sc+g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
	Diogo Ivo <diogo.ivo.sx@renesas.com>
Subject: [PATCH 7.3 0781/1124] tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H
Date: Wed, 16 Dec 2026 15:48:42 +0100
Message-ID: <20261216145402.373350279@linuxfoundation.org>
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

From: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>

commit 36a24da143782e640e9ab17f2919a9ba29df809d upstream.

The RSCI port types ask for a RX FIFO trigger equal to their FIFO size,
which rsci_scif_set_rtrg() clamps to fifosize - 1. RDRF is raised once
the FIFO holds at least RTRG bytes, so the receive interrupt arrives
with a single byte of space left, causing overruns at 1152000 baud on
RZ/T2H.

Every other port with a FIFO triggers at half of it, SCIF at 8 of 16 and
HSCIF at 64 of 128. The only exceptions are SCIFA and SCIFB which set it
to 1 because they have no hardware FIFO timeout and a higher trigger
would leave bytes in the FIFO.

Trigger at half the FIFO (8 of 16) for RSCI_PORT_SCIF16.

Cc: stable@vger.kernel.org # needs adjustments for 6.18 (rx_trigger = 15)
Fixes: 0666e3fe95ab ("serial: sh-sci: Add support for RZ/T2H SCI")
Signed-off-by: Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>
Co-developed-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
Link: https://patch.msgid.link/20261127-divo-ssgrlpcsrc-2996-rsci-rx-fixes-v1-1-cad6ce9f83bc@renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/sh-sci.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3342,7 +3342,7 @@ static int sci_init_single(struct platfo
 			sci_port->rx_trigger = 8;
 		break;
 	case RSCI_PORT_SCIF16:
-		sci_port->rx_trigger = 16;
+		sci_port->rx_trigger = 8;
 		break;
 	default:
 		sci_port->rx_trigger = 1;


