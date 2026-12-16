Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440176;
	b=EtG8VMtl/0i53TycxfEZewQh5QMTbbDBbbizUCJDDM+O2HzpFwQIhgvXB4k2zKZacv5F
	 VZ0QVxIwABnPCZ99/iIH36rGn1SVJoEwd5n75b8/w5aBfOwzpzbPWo4CQeOSmfBV/5CAV
	 TSvPAI8b37cC8hGZh8A2k9PB0sDkEFsqn59/2igUgN1zmqAMUKVbt94bHmEvLiaXQZip2
	 J6RU0FJ9U2wb4PgkYFsobZuHaky2I8ODq0+Vyre6c8C9ILciAldjnJHYU0isEwPt2DJ5g
	 uMDffeK++ua/NsaTtVWh0+rdfPLt8elaQRWHzhHgRpEpjr6AS53Wq1PBlkwS59AnBZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c3kb+f62/kSmSMZlhMZDeJnkIyBPWroPfPLwVwJplIE=;
	b=oksfzNBHaIM5sPq5wYxiKs5JzXvqkhiNxDGqJcTC63KPOg7v59yr6zH8llFUNv1kqHUy
	 JMBoEmuZL8wcWoZ/vHEm+5dushIlMSYSCyJcp5dFMIxgINMy6wu15t0alAy91E/gOgJcx
	 Lo/1EHX5O5aEEL0S+4maXYp00au1/PBOYyrAt3WBSWaB1+i52r+E3u+1CXmsQ/+5JNw1c
	 zqxCPwyiZ3+2ChMB6OgVM3TnYjui8iFkNt/mGcjl3KA2j042wZc9HpDtFpPwU1nvIOtWW
	 /BbZ7N0G1DMPH4F2CnC1QacwOgH7CdD273BB65zdnKRoi4Flbb4gKcA8i82YhloNTHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s+aMaQnu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE83606A33C;
	Wed, 16 Dec 2026 16:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s+aMaQnu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C6D41F01569;
	Wed, 16 Dec 2026 16:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440176;
	bh=c3kb+f62/kSmSMZlhMZDeJnkIyBPWroPfPLwVwJplIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s+aMaQnuKXfQ9KMVs4YxKhCU69keJ5Bg6gvuO1kpYwN8Q9F/gQ1amkcQjj+RIVNOF
	 Aex1AW/Mt+xmysD8Sgf2W9au+qolxGqnu2kMT+islNmc6FpmDNvIP6hYuHO1BBGQdd
	 cWYobjRdoYXwKcVzZ1892zikJhzcm+BODB0lhAzk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 958/986] serial: sh-sci: Rename port SCI_PORT_RSCI->RSCI_PORT_SCIF16
Date: Wed, 16 Dec 2026 15:53:37 +0100
Message-ID: <20261216145351.952164081@linuxfoundation.org>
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

[ Upstream commit d53f4aa9edaafda28e426d8e5eda7dc50f7ca94e ]

Rename port SCI_PORT_RSCI->RSCI_PORT_SCIF16 to differentiate it from
RZ/G3E port that has 32-stage FIFO.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20251129164325.209213-12-biju.das.jz@bp.renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 36a24da14378 ("tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/rsci.c          |    2 +-
 drivers/tty/serial/sh-sci-common.h |    2 +-
 drivers/tty/serial/sh-sci.c        |    8 ++++----
 3 files changed, 6 insertions(+), 6 deletions(-)

--- a/drivers/tty/serial/rsci.c
+++ b/drivers/tty/serial/rsci.c
@@ -458,7 +458,7 @@ static const struct sci_port_ops rsci_po
 };
 
 struct sci_of_data of_sci_rsci_data = {
-	.type = SCI_PORT_RSCI,
+	.type = RSCI_PORT_SCIF16,
 	.ops = &rsci_port_ops,
 	.uart_ops = &rsci_uart_ops,
 	.params = &rsci_port_params,
--- a/drivers/tty/serial/sh-sci-common.h
+++ b/drivers/tty/serial/sh-sci-common.h
@@ -7,7 +7,7 @@
 
 /* Private port IDs */
 enum SCI_PORT_TYPE {
-	SCI_PORT_RSCI = BIT(7) | 0,
+	RSCI_PORT_SCIF16 = BIT(7) | 0,
 };
 
 enum SCI_CLKS {
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -1010,7 +1010,7 @@ static int sci_handle_errors(struct uart
 
 static bool sci_is_rsci_type(u8 type)
 {
-	return (type == SCI_PORT_RSCI);
+	return (type == RSCI_PORT_SCIF16);
 }
 
 static int sci_handle_fifo_overrun(struct uart_port *port)
@@ -3004,7 +3004,7 @@ static int sci_init_clocks(struct sci_po
 
 	if (sci_port->type == PORT_HSCIF) {
 		clk_names[SCI_SCK] = "hsck";
-	} else if (sci_port->type == SCI_PORT_RSCI) {
+	} else if (sci_port->type == RSCI_PORT_SCIF16) {
 		clk_names[SCI_FCK] = "operation";
 		clk_names[SCI_BRG_INT] = "bus";
 	}
@@ -3016,7 +3016,7 @@ static int sci_init_clocks(struct sci_po
 		if (IS_ERR(clk))
 			return PTR_ERR(clk);
 
-		if (!clk && sci_port->type == SCI_PORT_RSCI &&
+		if (!clk && sci_port->type == RSCI_PORT_SCIF16 &&
 		    (i == SCI_FCK || i == SCI_BRG_INT))
 			return dev_err_probe(dev, -ENODEV, "failed to get %s\n", name);
 
@@ -3154,7 +3154,7 @@ static int sci_init_single(struct platfo
 		else
 			sci_port->rx_trigger = 8;
 		break;
-	case SCI_PORT_RSCI:
+	case RSCI_PORT_SCIF16:
 		sci_port->rx_trigger = 16;
 		break;
 	default:


