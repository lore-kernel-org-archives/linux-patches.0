Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385285;
	b=s6ZCFUvhlyd81Khqs6CXl2zd+iVIZCw0DDmf8m0dI20ECGx6cWKc6y/eEeV2p+tyf+zd
	 io4FIa9T+Bg1mUhwkUylyc4V0gjCs9YmZrxpLjhuXHTT63f3Ez2aB6+paW6TvvLR2OFde
	 LThFvlN5N0SLVb6vEgPHrJRy8zuNegX26l90h5ooZnIOvEcYZ3LiTVy8+QkcHBe0/RGqh
	 IK3AbV4XLCbGiTgyK+S7jH7yodSn0IuWnAfH/99ofAUWYV3x01bb6XtmvMpZQBdJfpN52
	 ZrLNqOD/tmzpuN6PWFfuiPK/MMHHUIX+2/ffYxGncVLWWlA0EQBXMD2FXw1JuOhkvzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385285;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MEtLO+yBYFUTZR4jLLQm8AzuomCO+I33mMFm/ihChBM=;
	b=Jt7QJVB9iNnc8UoDVbEGj28xsfWTh0zdWG+VMl7hd8xccVTHEAFp5N2C7lmZpofgmuEi
	 Ence4GekUQdJMlSpR//KU1VBspIDYRPv6XbG6lTNrEe/tqMkOAXsB3G3Mds8KQWMSJEVv
	 Ma1ejBv6jm8afuBqnDS8VKnDpbne2B7n/WLxTrVUZCSg3Xmkr5m9+kry+e3qxN6v1t0UM
	 g1q+JkmzAGB85T2FtjpzfuCou/UYevoZXDKEmt5EFaID4ocHHhqazwxXQm9wn5axsTy1o
	 671LSo3ZWuXnUQMhuHr9iczb44PJbLXr+VbUXj8UzBMS7ayHIolwH+V8TjvqUW3BM9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IKL1gGTv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF24606A33A;
	Fri,  4 Dec 2026 11:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IKL1gGTv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F8B71F0092C;
	Fri,  4 Dec 2026 11:54:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385284;
	bh=MEtLO+yBYFUTZR4jLLQm8AzuomCO+I33mMFm/ihChBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IKL1gGTvEumoTJDQOTcrMyCoUJszTklIfixD72BbXUrA1MrJb+6FT45Vj7Egw0hQW
	 Orq0jFdr9c9cewzGr+9WgxvCAVdfeMEPm3xo2MzyYgmk9yjtitEh8tBl9QSadQpigg
	 9TBsNTPhFN1oNRnAJuUVjyBvfIoLAH9yXF/SJxTY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anfernee Cao <anferneemelokc5@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 0491/1167] mmc: mmci: fix DMA channel leak when mmc_add_host() fails
Date: Fri,  4 Dec 2026 18:58:38 +0900
Message-ID: <20261204100714.851440989@linuxfoundation.org>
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

From: Anfernee Cao <anferneemelokc5@gmail.com>

commit 2d8927fadbf95e2d2dfa95bcc73882d6e19c2ce4 upstream.

mmci_probe() calls mmci_dma_setup(), which acquires the RX and TX DMA
channels via dma_request_chan(). These channels are not managed by
devres, and are released only by mmci_dma_release().

If the following mmc_add_host() fails, probe jumps to the clk_disable
label, which only disables the clock. As probe then fails,
mmci_remove() is never called, so both DMA channels are leaked.

Release them by adding a dedicated unwind label, reached only after
mmci_dma_setup().

This issue was found by manual code inspection.

Fixes: b38a20f29a49 ("mmc: mmci: fix return value check of mmc_add_host()")
Cc: stable@vger.kernel.org
Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/mmci.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -2418,11 +2418,13 @@ static int mmci_probe(struct amba_device
 
 	ret = mmc_add_host(mmc);
 	if (ret)
-		goto clk_disable;
+		goto dma_release;
 
 	pm_runtime_put(&dev->dev);
 	return 0;
 
+dma_release:
+	mmci_dma_release(host);
  clk_disable:
 	clk_disable_unprepare(host->clk);
  host_free:


