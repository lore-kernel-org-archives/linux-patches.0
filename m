Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382551;
	b=cR4ksLhSytOhJjc82m3oDS4Sljh/Px7qPU8M+ZD2gMDwQ8qxLyiFrVw6H6P8G08OM0RH
	 6dqxTVWRoQXwLGZjRXTcEoTvCZ8+GpwbdmJ2vSHn5tr/pbMa1r7j1iHQ0z4sXIRg1EbCs
	 jWU6K8zGhXw0SPv9ZfnjYs5fMtfQNkUWg6y3Rl+VRLpjk7ojKeiGw08lr7HZvE6oatV3D
	 cEJD0pEozTG0wgK+X3xzWDsZ11Z2mwzoRvFsiySo0MRCDcM3QpA7nGdZgxiBoeMsA/yv8
	 h3juQocwvo9vj3cVVGl2pg5iI8WACra/euNq9kpvmduIGBCMQ7SNYtsK+P7bGMMytvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=851GU/YVQiJdW5p08Sgvixs+NGUZiKeRZ6yf0P6MLFU=;
	b=0sc+7jyEn3Psw1QKr/v7vmErStpgsCVe8Yitu9x/joMeVn5mL4jv6rliCBpYyFmwK8rk
	 s2MhL02Osgq1jCiETFF1jvFK8xqlpGqnMMz3jLinT8z58PvxTljKb/CZtjX1UBfbmvFWn
	 i5T0Kt7n+o5DquapPErniDHhnqYew2Pupa6sMkfM9YWa8T2MD3PQuOAdtp9l+Hy5gruY0
	 afjphqAO8vCMDEh7JsZmPq3Is0Bdgs1QCIL3BpfHoT48cawKJ4+9XB7+XfpNXcuW1dNhk
	 nMHpWKBJMLmNoKAwDjsEiQgZfWIw6JeTSvHj/RU9O3EPAeo8hoUK6UjfubOQQehORVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NMZCFTrW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1088C606A338;
	Fri,  4 Dec 2026 11:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NMZCFTrW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EFE71F000C2;
	Fri,  4 Dec 2026 11:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382550;
	bh=851GU/YVQiJdW5p08Sgvixs+NGUZiKeRZ6yf0P6MLFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NMZCFTrW8Gj1wXbqs7nrx0uM3m2Gz2a//UoUiZSpqBirhWnDr4bSjqA4C7kTK5oCB
	 6M5ldg22VEOBhNv2xPFP/h1LRd1WE5VYFQu8NohxjLANr+cEjsJ6/NL/JEOq6GIrxo
	 eIP2zA7YkPo5MMvCclybGYbgf9p3rA8xIiM8w9f0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 495/703] qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()
Date: Fri,  4 Dec 2026 19:06:34 +0900
Message-ID: <20261204100640.973902728@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
@@ -801,8 +801,8 @@ qcaspi_netdev_tx_timeout(struct net_devi
 {
 	struct qcaspi *qca = netdev_priv(dev);
 
-	netdev_info(qca->net_dev, "Transmit timeout at %ld, latency %ld\n",
-		    jiffies, jiffies - dev_trans_start(dev));
+	netdev_info(qca->net_dev, "Transmit timeout, latency %ld\n",
+		    jiffies - dev_trans_start(dev));
 	qca->net_dev->stats.tx_errors++;
 	/* Trigger tx queue flush and QCA7000 reset */
 	set_bit(SPI_RESET, &qca->flags);


