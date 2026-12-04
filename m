Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386751;
	b=mLidt0Eq3VeWrqFW62ny0vAcLAEcZONpB2MItFIDWDsbUdas4Atv1tAKyz9mLi2t1uMq
	 plvidpA5yFmSSNG9wpD1z/TxqWq5sgbnaLM5pVOI6Sj9XRMcL99B4hizJ2yMZa02D29EI
	 6c1EdbSbLWXKLuyehopDguKIF97kJfd8W4QVC4kjZ3mzZRgpfWgxRbLV7PgxG5v7q464T
	 svZXHDxqh1qQ6N80cCYdvk8w83FsqsH5yPhvvB4iSPKlvF4JGMSOZ+Jq3cPsLuBsIQmfC
	 BJYIy+VpqNRFo11x7rhZqiJd2jJWyxw+1dCgPwm4SEOw48SEEnqOPSj3iAnsIQ5PXJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2ArbeBV4wzmYlaLOh0piO7v2CFiFzhGOGvgUDfiu4WY=;
	b=Ehysvg1pNDthR7U50zZHA21IYT1t306MNf38e6cms38rQBeNhEY+tFgxtYwUdUUe3VOy
	 Dur5oyQXT8L8ircDi74DPfsnguO67hWtfHAeCYCFKxqqrjTvhu0RE74mcpAUfDWEB/cN3
	 ZgWq1tJt0vAym3iXhwQlo2x+n6ySWjHMgnbWnPxpdHtEjsokxyOXlQd+cntJ61VvLWf8q
	 JUvRyc9QhquXoqj0NV7NV6/BjA7quHt9ldaanmMqAfWkDCqTf3jJKnCAt2gSHTfe7ilXs
	 Ivo2yYI82DuvppZsjroUhExfeoFXiP+nCm1ssP32o3OqSu1Djb+LNyzuZ79uyiOfLzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c59CCXA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B09606A32C;
	Fri,  4 Dec 2026 12:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c59CCXA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91951F0092C;
	Fri,  4 Dec 2026 12:19:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386751;
	bh=2ArbeBV4wzmYlaLOh0piO7v2CFiFzhGOGvgUDfiu4WY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c59CCXA8wvgXRUfJx4UxfkGyetLj9zRZcKqnk092gkzPsYv3zBLs3ElZauJwEHyf8
	 XV2wtWpO43TPdi/e6RUyT2kNENBfGi4JK/HOttymnte80FVZj2VsITU+xpeRR1kkC9
	 BAOSMYLKM74xgay3K1TF9sTVWRnRsMXEJ8yynsDQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 1071/1167] qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()
Date: Fri,  4 Dec 2026 19:08:18 +0900
Message-ID: <20261204100730.093909781@linuxfoundation.org>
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
@@ -811,8 +811,8 @@ qcaspi_netdev_tx_timeout(struct net_devi
 {
 	struct qcaspi *qca = netdev_priv(dev);
 
-	netdev_info(qca->net_dev, "Transmit timeout at %ld, latency %ld\n",
-		    jiffies, jiffies - dev_trans_start(dev));
+	netdev_info(qca->net_dev, "Transmit timeout, latency %ld\n",
+		    jiffies - dev_trans_start(dev));
 	qca->net_dev->stats.tx_errors++;
 	/* Trigger tx queue flush and QCA7000 reset */
 	qca->sync = QCASPI_SYNC_UNKNOWN;


