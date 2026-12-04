Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381251;
	b=x494IKoQaWIlqkvvbVDEke437de151h3CLjBP+v+ToCg4c/MxJD/v+3xn1qjl0Haswk/
	 Boh4dg8Yjd7yv1BVbxqOLkNjRw88H8nYKjHe5WMnFl5HGXKDyNh50P7a33fGe+T7DB4FH
	 dRU5UWqKm6JGd6JV5z4BaWOx8fiZ5yOd39pVCqfPNs3ITNJaCnAykjuSic/ndvWXNJExR
	 g9FbSoNQk6FN/yq0BmFfziHOBwBL1uRBgoVYM8gLQG0NCIm6ZWvFFQYXsunDm2IAdqUr6
	 oxLwhXYHNnvorZb0SEVzAuJILWNHeJgfihq4pvcCczoD+1gKoVAy/MsWCCfF0vZ0eEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381251;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2Kfk/MhrJHiHn3rckROP7LHl2F/zZCSpe0/V8RwWgXc=;
	b=ej+eHN6tWmDxBbVqGMOLM/nrT1FJUpA5hEHcgEXPrCmXX1N8IS31umAn9hf0QCfACOGh
	 KPURRCQYq8KyQ8P4wjKQ/HO7VBHOplQDAbIoVtHYuo8+fShpC+E4xzLZWusfAyORZBQHg
	 oqjsYnM4jdksyMR28d9+iGwAgnU12uwNmNnUKyVUhXJXb1FW/gqIWobCFBS4j4lK1j/VC
	 a8MEOvFdBomipw1Lxeh8XWVJqSqCA/zUox1bSwNKr1BSzGkmYL96SeGtdxAkiuJ8a66NG
	 /XC7usuajct/fAFY0em+2FSN8jEhIC61SmrvjRF3hi1M4rOK0VDKrBIoCmSJ3GHJHLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vBrOaoFw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC3D606A682;
	Fri,  4 Dec 2026 10:47:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vBrOaoFw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A73181F00936;
	Fri,  4 Dec 2026 10:47:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381251;
	bh=2Kfk/MhrJHiHn3rckROP7LHl2F/zZCSpe0/V8RwWgXc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vBrOaoFw5R0pzPur1nbWI2N7lymCTThaGlXRpkoicoPv5nG3Uo9iCKrk1GqZqs6IL
	 ULj5tCK8UzCt++qTVMvp7pV4xCaMV87ra9VMaqlXlhy0WTeHgl/papRlEx1tnMttJ/
	 q75yR1Db+ZVd016xdL2STsiN0TFMR/yZsvPRg5EA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 625/742] net: microchip: encx24j600: Avoid unsequenced accesses to jiffies in encx24j600_tx()
Date: Fri,  4 Dec 2026 19:08:09 +0900
Message-ID: <20261204100651.706592465@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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


