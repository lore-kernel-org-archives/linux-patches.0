Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384037;
	b=WFVbYsosI1XHEikUk7Lcax0m1emEYSqpV8zuoMLnDCca+uu8w7NngorRB69vD2w3MLFj
	 Qs2Y7S/vTnAg1BmUPqMHbykKgS/X+5/5ZWc1jHLKtiacRHXPrUU95g85ByNHC4X0cQgQJ
	 NSsiab3w90ZrlgTEe74x27rUvUvZ4IvXzCe4GBwY5XpP/ZgYGgHw67tHSZ3S3BjakX7e6
	 NUglKa8ViJMG6NHINTAOocIfOvDJQMpvwxbAz/gA6wzGaqY8vlSLZIChEageGjiFzfPdJ
	 SG6owhNwtVyQ9pn+Y1dOcc03XPiGoTA73yxL+4OW71TtBUhEPhDx+xeLh+SqEjAQquw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3ukNlovjzBri8VQZnEw0ijWGNYaFI5aoGHYpgYoQvPU=;
	b=sO1qnmIy9kDIRPeYoBLsZR4VjEv0WCWf3+NQAZHDoaBOVMLQEvTqb9rFojidiG9ULcGL
	 b4BFzuMFFPZLv6cXkjAEBFNvZZg2pIgBIG7QmPSNztbf6nnI28X0zkoi8Y9fJQTtGi9nQ
	 /x/XluDM9ki4f6nw33ZG+4qUbXy5YbxIQprTUqIB1TPYrItRZaDGDl514B+u+hBsqfXwz
	 w5OWCd/1bKOq4cqgXPFI/6i1DkFGUu2UqU4mJqUJX3g+xLxMTLpcYFpP7Rs01alvWJUgS
	 SuNNSPUDjXea8ZYBH8cG7/SegHZf6ACatJVu/ISF6vmE/Q9aUn6L3cug/KJIw/nz/uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sgz2tlrI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FDF606A32D;
	Fri,  4 Dec 2026 11:33:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sgz2tlrI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6E251F000C2;
	Fri,  4 Dec 2026 11:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384037;
	bh=3ukNlovjzBri8VQZnEw0ijWGNYaFI5aoGHYpgYoQvPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sgz2tlrI6KokaZDSU8o1KtuVPH+JBG+Ya4mjlaubHgSwNuUWKQyCMNRWBZHzeA5O7
	 KqyAmlWPYnn1zvCowcoO2rxEDTsdyeTOvsxCxg8/GqWymSuNvTYmCFF0cpKTevSXZV
	 l+g7mGiwgxD+efYNTCR8WCN7aRqQeKOG5vdyF3h4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 470/555] net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()
Date: Fri,  4 Dec 2026 19:08:33 +0900
Message-ID: <20261204100627.194873481@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -893,9 +893,10 @@ static netdev_tx_t encx24j600_tx(struct
 static void encx24j600_tx_timeout(struct net_device *dev, unsigned int txqueue)
 {
 	struct encx24j600_priv *priv = netdev_priv(dev);
+	unsigned long j = jiffies;
 
 	netif_err(priv, tx_err, dev, "TX timeout at %ld, latency %ld\n",
-		  jiffies, jiffies - dev_trans_start(dev));
+		  j, j - dev_trans_start(dev));
 
 	dev->stats.tx_errors++;
 	netif_wake_queue(dev);


