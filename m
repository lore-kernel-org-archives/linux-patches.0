Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389382;
	b=PPff8sNIgBLQ9f2TdIxNYiBmTpXsGHK8Mz+oiGWkuBlx9u7tkaAtsqGwkPxuZkr7C6q6
	 xUuQchtlpfhOBDPiNkyf1fIjDUbZ8IemiUniRjfBTW/Q/DOVlYKRJ7yMmUAqJwRVBUum6
	 sHJUS9UQk/AAQ5xvPuV96rQ8bpCLNEbCGVITMcdHBCYXcYfwQscm1rP69iLLcLOeWnKwQ
	 xNTqcZPtFYsh29uR72vr0rOpyPLOwU0vnUtGUo/8xyGTu19LDaiMZd54pNAM/LicXeqFT
	 EgEMpUHP1AdlamDHHPN7qw/oWRvEKeb7gOBGqlLNImyNBI2dm/GpHcY9mW0/6WZH9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i+ni9qtXtC5EV/B9OUENp17UzElGOoTyr3wfGMfBUcw=;
	b=LgCPEwy/K/F9BTMFmIbbstFjUjU3+OwapZOVFy9mBqMSX9t8iNJaCe/M6OZ99AMII8tV
	 FjnQ3kaH2YHJYBGU//5242L+KEEnYjlKIw2lC0EXmCFxW23CyQruF6ve4SXxlcN0Ji0Hd
	 y8lVSfnJVxMdZOENgXXvXRN8wuH3XCxaNE8Vb7HnN0z3hkShU008r7yfSwLsmrNA39HOK
	 mo2yO8P1MkLCyvi+6jkiYgbb7lPin++GyUfFBtyYiAfKsA6+/idqBwFY2gjk/Yc+aarnd
	 uFT8p74NEHOCjYHt5pSEI7HynoAf6x2mQ6HIhjtPpImUvoY61BtvOoXmd+sSNGWmTlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="KteK/Vzh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30553606A322;
	Fri,  4 Dec 2026 13:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KteK/Vzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CFAE1F00933;
	Fri,  4 Dec 2026 13:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389381;
	bh=i+ni9qtXtC5EV/B9OUENp17UzElGOoTyr3wfGMfBUcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KteK/Vzhp1Ejmr44uqO7e4nUNAqRB2uA5R9T280C5hoiS8TVopolW8kdjcwU+GTTB
	 eaVZbuWn4fcj6G0G/F801uSk4w26Z7JFcyrhqo0QDHprFVhMZdxJK8vLHsde/QSfJ7
	 QCqxwq7xmrYS8mriINz90cstK2TCxRe4d7ExBfH4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 0969/1059] qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()
Date: Fri,  4 Dec 2026 19:08:20 +0900
Message-ID: <20261204100709.116916932@linuxfoundation.org>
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

commit 695d0824cb6b27ff1a1cdeabb2d5138f00b15251 upstream.

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appears in
qcaspi_netdev_tx_timeout(), which can break the build with
CONFIG_WERROR=y / W=e:

  drivers/net/ethernet/qualcomm/qca_spi.c:805:16: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced]
    805 |                     jiffies, jiffies - dev_trans_start(dev));
        |                     ~~~~~~~  ^

Per C11 5.1.2.3.2, accessing a volatile object is a side effect. Per C11
6.5.2, unsequenced side effects on the same scalar object are undefined
behavior. Per C11 6.5.2.2.10/12, the evaluation of arguments in a
function call is indeterminately sequenced, meaning any side effects in
the arguments are unsequenced.

Printing jiffies on its own is not that useful for debugging transmit
timeouts, so get rid of it to clear up the warning.

Cc: stable@vger.kernel.org
Fixes: 291ab06ecf67 ("net: qualcomm: new Ethernet over SPI driver for QCA7000")
Closes: https://github.com/ClangBuiltLinux/linux/issues/2197
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Acked-by: Stefan Wahren <wahrenst@gmx.net>
Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>
Link: https://patch.msgid.link/20261115-qca_spi-wunsequenced-v2-1-8cf32f12d546@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/qualcomm/qca_spi.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/qualcomm/qca_spi.c
+++ b/drivers/net/ethernet/qualcomm/qca_spi.c
@@ -812,8 +812,8 @@ qcaspi_netdev_tx_timeout(struct net_devi
 {
 	struct qcaspi *qca = netdev_priv(dev);
 
-	netdev_info(qca->net_dev, "Transmit timeout at %ld, latency %ld\n",
-		    jiffies, jiffies - dev_trans_start(dev));
+	netdev_info(qca->net_dev, "Transmit timeout, latency %ld\n",
+		    jiffies - dev_trans_start(dev));
 	qca->net_dev->stats.tx_errors++;
 	/* Trigger tx queue flush and QCA7000 reset */
 	qca->sync = QCASPI_SYNC_UNKNOWN;


