Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386769;
	b=SC9Sz/uzg+BMGPSTcpMXynu49qWfLBi4dI79UkA+QtsU1gSM0B6vw7zwOX6hi6jFFsIR
	 TV2Ly7LPNn1r7I4Qga4dBVR9MOfnRGGZWYdxykToGSPB5D8hzRAVhx8wpQi9nX4m5++iO
	 20PxIaje7rx3ZD807WdAtefFAJ2uV+QExeTMEU7aa6LHlyQdCyCmZbJYW/QRspAgDJDAA
	 yQ2IulZdvxqJ9zDa5Z1GYU1yTx/JdFHW4GDWS5cdNbV5LJNOa1swdOBZdIw4DhfqfwveK
	 elq1wrTqdRFEYsWHeHvYBdqSVtdUnKp7WHYUclSS/If8Uwj0E8tIHrmIGVyStLyPVkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386769;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N2QThrXi7JVDLT1D/F64vrQU5jc727LlXbzaQ2H+P4s=;
	b=PrE3unPoomFXW3C/8Eq7K390qxZ4HGN8XYTPyIos2nQ7+SwwNs57RjxrF6VhDj44BLV7
	 DlcrrZltUjml4PQ9j3VCDTA3NSY0BFlBczNuO8QaRGdDihfcoKzit1rju9PnLymTecw/a
	 mTBPd2JfZaHx1DNBRkXxm0o1MTmxBSuymLxHoeChLXHcd/hUWet5XQKdDThAkxpt3uau/
	 cMQWtTYlcPmGWhq6UhT/fqWqkfWiF3+yNwUHPZqTLjpLPQ+DbDB5VDBo0pyXvw1bdfgAk
	 WE9Fe7i5GlfIEVvpWbE6s2Ow/lZnd4/kGyzYK3WA+olWBnI18nLylT/48QwtZBhhz6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UeP3uAkD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702D9606A322;
	Fri,  4 Dec 2026 12:19:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UeP3uAkD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E093D1F000C2;
	Fri,  4 Dec 2026 12:19:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386769;
	bh=N2QThrXi7JVDLT1D/F64vrQU5jc727LlXbzaQ2H+P4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UeP3uAkDMtdOg6UvrNpaSluRBjaWCGfCveSPcRkio6ksnV2HP1X7OqF/IYtDwnYLw
	 gcF1bvFi4ZUyVfVzZcn9SCXiyYC6sC0dl7mWPKK0ld/xTzx6lGk1Eufbr+YjQXOQz3
	 Vl+6oGQmeAHsGVQhNIlKgc4AGLMjsgCzydx/pa0I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 1105/1167] net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()
Date: Fri,  4 Dec 2026 19:08:52 +0900
Message-ID: <20261204100730.971977911@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Nathan Chancellor <nathan@kernel.org>

commit 5ec918f8d66a0311c52cc767ade67e7019beb176 upstream.

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appears in encx24j600_tx(), which
can break the build with CONFIG_WERROR=y / W=e:

  drivers/net/ethernet/microchip/encx24j600.c:898:14: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced]
    898 |                   jiffies, jiffies - dev_trans_start(dev));
        |                   ~~~~~~~  ^

Per C11 5.1.2.3.2, accessing a volatile object is a side effect. Per C11
6.5.2, unsequenced side effects on the same scalar object are undefined
behavior. Per C11 6.5.2.2.10/12, the evaluation of arguments in a
function call is indeterminately sequenced, meaning any side effects in
the arguments are unsequenced.

Add a local variable to hold the value of jiffies before the function
call so that there are no unsequenced side effects, clearing up the
warning.

Cc: stable@vger.kernel.org
Fixes: 04fbfce7a222 ("net: Microchip encx24j600 driver")
Closes: https://github.com/ClangBuiltLinux/linux/issues/2196
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/20261114-encx24j600-wunsequenced-v1-1-c978fc36cacd@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/microchip/encx24j600.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/net/ethernet/microchip/encx24j600.c
+++ b/drivers/net/ethernet/microchip/encx24j600.c
@@ -891,9 +891,10 @@ static netdev_tx_t encx24j600_tx(struct
 static void encx24j600_tx_timeout(struct net_device *dev, unsigned int txqueue)
 {
 	struct encx24j600_priv *priv = netdev_priv(dev);
+	unsigned long j = jiffies;
 
 	netif_err(priv, tx_err, dev, "TX timeout at %ld, latency %ld\n",
-		  jiffies, jiffies - dev_trans_start(dev));
+		  j, j - dev_trans_start(dev));
 
 	dev->stats.tx_errors++;
 	netif_wake_queue(dev);


