Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440170;
	b=0ZqpgrPvLH+T1girUqvSZsQvUZRtRagoi/r4v0M1fllxdQcWp4Fm5SCeq2DeIUxqmP86
	 D7ugTy4mnVphfcfsviawrzk3htL076uG2TZ1f3dzBBo4kB/RD+lRDJ9B71KeQXV2Rp0jf
	 wZo4ZF/gS8/fDRmO2gAmnhF6filzbLeTtRZvRe2XH/afQCVnsHP0kI+ZDslGYDNwt2VJC
	 He8KQ0YFwKt5pK67voOeK9rw3pOhYs7EVLkmBGr7JiY/YewX/UMnCBvu5IZx1PP6TwDuv
	 8FrzLvdJG+Na/7AJyJcRpvP7DOKt/xM6rFWIG5rwA2JbGjXqlr3yHYeX+xq0qqqyeqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WHPHmM3nwFhCYQP1ypiBamcCbuo00vIG+PAto51z8IU=;
	b=vF7YK3IB38ndxFTTez3mZkn9tL2XgpII51eUQfDe7Ex4Wc8t3o8NS57E5ZMGXBZDUV2F
	 u1d7XjIDvs4Q2YyHjs0CYkxd60McXVMlJgnEUsPvyfchjsaLeAxS9hafb5NS/1xBtL2Cn
	 prqBLgL8iwADTHkVxbeA+9dycZ/lBFiRECdC7NREuHno0BtKpgFHS1gW0rB/8f61iz74i
	 ujyak+rENyUNaWpaYer/QDs6CKxDJW0VAfpXhDjbTP6HOirFRVLHG1XGV2I0sH/1UPNfH
	 GOA1uaj5ML9ouUDTBD7DOJnMw8SP8KsWWwxWNdvC2B7YX9dov1CtFv3wloitwbjRD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BhUHkSGR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7371606A33F;
	Wed, 16 Dec 2026 16:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BhUHkSGR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0793A1F01567;
	Wed, 16 Dec 2026 16:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440170;
	bh=WHPHmM3nwFhCYQP1ypiBamcCbuo00vIG+PAto51z8IU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BhUHkSGR8NiSPQXSt3ygpHkYlOrVcP/2+P4nLh54tSAdjIzXPLCpRqzTO1Sb/tx0t
	 F4wPhBYwpJgq25dZhW1DFdywF+fRC5FMJteV2hRdA1E6GwQyrrpy+KZPXXA5qdzA1q
	 LD3Cb7fnX45D9zgnFUjfo3fkNHRkYM50pSzsC3xg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 956/986] serial: sh-sci: Drop extra lines
Date: Wed, 16 Dec 2026 15:53:35 +0100
Message-ID: <20261216145351.904148126@linuxfoundation.org>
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

[ Upstream commit c17db4d06cabc7746d48d99c6245d19bd55077d4 ]

Shorten the number lines in sci_init_clocks() by fitting the error
messages within an 100-character length limit.

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
Tested-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Link: https://patch.msgid.link/20251129164325.209213-7-biju.das.jz@bp.renesas.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 36a24da14378 ("tty: serial: sh-sci: set the RSCI RX FIFO trigger to half the FIFO on T2H")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/serial/sh-sci.c |   14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -3012,11 +3012,8 @@ static int sci_init_clocks(struct sci_po
 			return PTR_ERR(clk);
 
 		if (!clk && sci_port->type == SCI_PORT_RSCI &&
-		    (i == SCI_FCK || i == SCI_BRG_INT)) {
-			return dev_err_probe(dev, -ENODEV,
-					     "failed to get %s\n",
-					     name);
-		}
+		    (i == SCI_FCK || i == SCI_BRG_INT))
+			return dev_err_probe(dev, -ENODEV, "failed to get %s\n", name);
 
 		if (!clk && i == SCI_FCK) {
 			/*
@@ -3026,16 +3023,13 @@ static int sci_init_clocks(struct sci_po
 			 */
 			clk = devm_clk_get(dev, "peripheral_clk");
 			if (IS_ERR(clk))
-				return dev_err_probe(dev, PTR_ERR(clk),
-						     "failed to get %s\n",
-						     name);
+				return dev_err_probe(dev, PTR_ERR(clk), "failed to get %s\n", name);
 		}
 
 		if (!clk)
 			dev_dbg(dev, "failed to get %s\n", name);
 		else
-			dev_dbg(dev, "clk %s is %pC rate %lu\n", name,
-				clk, clk_get_rate(clk));
+			dev_dbg(dev, "clk %s is %pC rate %lu\n", name, clk, clk_get_rate(clk));
 		sci_port->clks[i] = clk;
 	}
 	return 0;


