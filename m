Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389465;
	b=Mfto72DUHBsATAADzxAz+uREVZ9tvpEMKWYK2HlQk+Z7hitHGdeLOWqJUGw4VI+MhynI
	 gU9DPJjE6Z8rjZHXTcoVlp0f23G2kPVdeOxMJ6D54xSAHtOQci+ghWGlBYpeObHB9IbTP
	 FkgA2/AmK3hnt9Dqi/OCbL6rJNyAkGTLjqJBFAIC0aJrydlR8/n2gRFSz0HqeJJEmXX8C
	 b4K0Ri+kQC/HLycULyhYHefUMKdd5/rcxDCrAFA9ZD8ayLt+h6ppOqVKKZzAi7aRxzwAr
	 3bmPgsVjZ9X1fXFVgdNdEYQU0QhTPY55jkW2teuEt7AsBzjUXyrhotGPM0VrzUWPK1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aUTHxKq3QMBlh3DfhUuMTu96lYJJkhYltCyWvDmrhrI=;
	b=kMatkpBg9r94iEiZKrBNRjRpC63qpRXCtP5qrRJvHGElbVb2SP50PvaFNH2yVqEwI2Yl
	 9maVjKnsO3CnXGXXyQPdqn4DGVGmb/DWhF6OGpgRz+xE9ZtOS15piVZvGk+tpnnAMVNn1
	 LNga9PZn7aipqKDBSl0PpPvcrch1ejYIrlMF/VPe8MsGeLRn6903oCWKxhD+Gd4UfngM+
	 WieWOQe6E8oXoqrzCMxbjt0H4tkx0gITpehcgj9EKDTMVz7XJ2Wx2tkM5e5d2Ulcn6mX3
	 3VFvrAsVLngSjH3nj9v9PJzrGJz/52pFa8kB7jOEmEIO/7oHZSzVeVgKBYQyDHFU9dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SV0K3VS5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6354606A32D;
	Fri,  4 Dec 2026 13:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SV0K3VS5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 212D71F000C2;
	Fri,  4 Dec 2026 13:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389465;
	bh=aUTHxKq3QMBlh3DfhUuMTu96lYJJkhYltCyWvDmrhrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SV0K3VS5kUh5C/jmSILyGDOaJ3zMNYVcoukbo/Tj4UDJ1auWsb+qR7eVmROIy6/CZ
	 MXXPdzzE/vK3moUgIRMjovZMpL1B8MFREF3+HM3dTzYqDNBhi3a/QaNICBkvK4ATct
	 TrhHrEJtKN0z/e2xXH7TmSgxQTwPqo9wh9PaTz9Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 1002/1059] net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()
Date: Fri,  4 Dec 2026 19:08:53 +0900
Message-ID: <20261204100709.943673495@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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


