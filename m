Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381101;
	b=omKkpQpiGfqfUi7VZ5RhDHWpYCoZDS94yGjhS9PEKLdV8I2uWbsJvm/6k4klVlFxFHwv
	 P5WfupKLI8ZR0DkcOqzplNkgTOvc3rhBShvHqxs+H6MRfpdE8wV1vieeecMJf+jbC3F0O
	 P+t0YE2S7w08yEtn3x/bkl8taWtzkeN8nLh7v6//spHiEG34VxFKhZlE/DgL0lXwOnijm
	 wIef3iDSA6ofdZ0EU5E01RAJN6TfUx9KVVi5x7wzdhGSs1ky3tLqDnunhvrOQI0yuXnXn
	 2rL42Av8wPlW7QPdi/tM19qCfXst4LG4afo3Qoba2aAItBGPtLUXprMwRhO2JlRd3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yslU4pYMTUIJMd5YQh3Bjkir65n3cQ1Y0qOZJ3yad4s=;
	b=KPipnDit4l9rzgCCDCHnDdkfoX5mPF7IeHTazt1e0CT2xCALk+gc8x7iFB3a0BpieG6j
	 WCMA+suMc+mIWm2z4goKmmSzsDMFFQtrdEM8v+4HYPWFQIvpFp0YK3NDQRzzNzZRyTL5N
	 Vq3PHzdYkhbZAYTgjN6DOZeXikJgxePjGrKyLGBwcP5/6wvqYMhq8zFGxXfd6Z7ZFW3Gk
	 m4FVM+OQNiOj3lDd10CucawHxBLpbf8JXXlnrJ43M1JG1EDZztJ/R5tWuqV5oNJZ/I+xU
	 GpN44ttAdhrsIXS/00JxFc8FX4LFjlIwUjlB1IXgTwyEyvMN83vHzTBfQIvWbpPEy2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c0D3bnzQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6C22606A336;
	Fri,  4 Dec 2026 10:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c0D3bnzQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0371F0092C;
	Fri,  4 Dec 2026 10:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381101;
	bh=yslU4pYMTUIJMd5YQh3Bjkir65n3cQ1Y0qOZJ3yad4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c0D3bnzQD2z+nSbL9ykvFn2FGTQPMR1e1oRf3SeKvIQxlLTsLrrZm39zBJZw/OS/9
	 9FHqmu06tqiY5Qdk0+T6M+1j2cj82x2icpBLxz212hFdczw+RknlBbd2nORpU6iS9Z
	 a8TXJjec4Wc8equ4aU2YSshW/QGtsnEHkocGs/6s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 558/742] qca_spi: Avoid unsequenced accesses to jiffies in qcaspi_netdev_tx_timeout()
Date: Fri,  4 Dec 2026 19:07:02 +0900
Message-ID: <20261204100649.974371078@linuxfoundation.org>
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


