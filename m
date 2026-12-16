Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440168;
	b=vJxW5L0XLyFfXljeEkfi2+3jJw38F/+7WZQro61H3of2guyjyPw/3FI3SKJv/rUXgkwo
	 k1wlgxnmjOV7c1ZRbh18qztPAxcsCItBLFM/BI5m/li62/i7yJ2hf6HXytMutIwF90Daw
	 NOyalu+G22k/N8u1pcsFFZuldg3LHDkV2t7LHZtKrxqFnqwNLTMf9m0ndXc/74XAd32iv
	 +4AfMOQuDV5do+Tk9uL5mC8HkaRnSKtaqQsgcW5syYNFEpug7+8SkkBJUcr/DQ3PfdvHG
	 P3aEhB9rGI3/HZ4P2sezC++GOxeNEC7ClsASMpZZYM/K3mGFtofhDP27EZTPTS1TQbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S0KCY5fJXB2hqln7O6QKNSnjmua7cz+qLOiXqw1LkmA=;
	b=Tw1/OWjFmEqhsofuT6lpnk/Pky8eMasm9Qa9HBP50F14NKc7gpfxcCdSkNg+3iiQ+W+Z
	 k4GbGvtpREgBhoYYe4JQHsnMtpMdiUuFhlmRp2EjQxuVPcj3dnv5ciSq89XhzluuuMPgL
	 b+/KFmOFsu7/y0in3qM7kdvzCcW1nIS0NLK6WBMkXSEKfbtcz4tif8oWZzBXCAVE9ci0F
	 sROf+Bj/exth2UbcCoPwt74EyrUjVlNXeAwIRzHF5JnjTgkoNQZ8f8XEARYPfzJOfPaPf
	 OkqiI+tr5acS0FsFW9p8g64r7yhsYFAIdhy7TDk+PHBl2vYHQLduJv7dbrItvunzxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wna2f19Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1058E606A32E;
	Wed, 16 Dec 2026 16:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wna2f19Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DB351F0156B;
	Wed, 16 Dec 2026 16:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440167;
	bh=S0KCY5fJXB2hqln7O6QKNSnjmua7cz+qLOiXqw1LkmA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wna2f19QGOtM3z2JqiFq3Lq3guYgnCsZ0IaKSt1wzfVj8rKfrEI2iXEU/k3qBI9mD
	 Dv6F4jDbGX7wduJe6+SOB21fy4dKC9BNZxP0QQlUs/dQC8nhxPAWMDS5ugV2CxXqZp
	 Zr6eVrCMHABpRfcNfJUwcJSAABYjDN6a8oOMWqAo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 955/986] serial: sh-sci: Update rx_trigger size for RZ/T2H RSCI
Date: Wed, 16 Dec 2026 15:53:34 +0100
Message-ID: <20261216145351.881032636@linuxfoundation.org>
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

From: Biju Das <biju.das.jz@bp.renesas.com>

[ Upstream commit 3a3ab10245b6779e32114bc70052ec7a8a380152 ]

The RZ/T2H RSCI has 16-stage FIFO. Like other SoCs, set the default
rx_trigger as the fifosize.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20251129164325.209213-3-biju.das.jz@bp.renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 36a24da14378 ("tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/sh-sci.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3156,7 +3156,7 @@ static int sci_init_single(struct platfo
 			sci_port->rx_trigger = 8;
 		break;
 	case SCI_PORT_RSCI:
-		sci_port->rx_trigger = 15;
+		sci_port->rx_trigger = 16;
 		break;
 	default:
 		sci_port->rx_trigger = 1;


