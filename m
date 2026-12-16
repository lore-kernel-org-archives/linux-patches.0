Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439716;
	b=SlQlvCi8mzzvcGdLrUyj6ychROWMpwx6Ri+pNlUDPKto1oHhhMbF7NmTdrxLH/SQg+mu
	 bTKTWTWvsSHMgbRsgs93IWfBqh6A4+JRQBSGJayJ0txtk42z/bl6WrzsQVdANXSbBecYD
	 WaUrIDbTyKZLe+o6NamRKMAxKWG9LgdjRyC7qgK17b8QECCeLu12hoLkPnI8oDfo0LSRv
	 4L20NdDZU2edNqyGfGr6F+FNEj93VXmXbwrA2xr8LKpH1u51AzL/zX0fZYT7eP5695PQl
	 Ne0Yn/lTwSWsWiysFYEQ5XjYdSJez6ZhSA0KStm55qOkbUOHDXMYHv1HE28ANuWO1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kGSsolCi3luuncdoJSMWggtTcpCuPz1VUxVj2ZZyGCM=;
	b=JlsZiB1JAm2kzy/Xk7Oia9va9GQx/ia6tp3vc9zxK2+rTmYtnlhGMjgQ1/y86dINHQBI
	 ebV5GbmtckdfkDm+7X99ywmMtqQ0X5EEzXAcVdDw41txd23kUzPAWR/Ukhtp/S1NtiQ0i
	 0m76lQ01VR1tfslOfge+80hsi7ZQfPS9qliot8V65W/hdKsHVX3LIRUPar4YQYkwdWQUr
	 TzvJP/WxdXhdU+EAgLgATKCw/MJF0d2bErtxbx0H4e8OTCaAYFL4wmlNtvJOrSgpko9oV
	 Ey5jzfmht41uISGzynqbBGBwOefFLwbAH01qjpeOCeb03nQTwZTla2yEl7OWZcJ3Zmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDJkfAH+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F36606A31D;
	Wed, 16 Dec 2026 16:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDJkfAH+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 902BA1F01562;
	Wed, 16 Dec 2026 16:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439716;
	bh=kGSsolCi3luuncdoJSMWggtTcpCuPz1VUxVj2ZZyGCM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lDJkfAH+ShdWpofpoNoiYQKdfcjmTpzWN908jkMrOJ6WvbXiYMa+4Es7gqA8jm+gK
	 hJ9oEiUGIMO8PQKmu89ZpoRkEMHPDQ8lp4J9oVU+VD9dYWXida84E1aB4ivnjyBu2N
	 73DvB1fFAfRQPYPigDAKK4YYgT4ylXJzEM29F/S4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 795/986] nvme: mask the status before checking for Host Identifier Inconsistent
Date: Wed, 16 Dec 2026 15:50:54 +0100
Message-ID: <20261216145347.974441878@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit fa213b4b77bbe032fd6b0ae8dc5bcce5531ef206 upstream.

nvme_pr_resv_report() retries with the legacy data structure when the
controller returns Host Identifier Inconsistent, but compares the raw
status returned by nvme_execute_rq(). A controller that sets the DNR
bit on that status never matches, so the fallback never happens and
the reservation report fails against such controllers.

Mask the status with NVME_SCT_SC_MASK, like nvme_status_to_pr_err()
already does.

Fixes: 5fd96a4e15de8 ("nvme: Add pr_ops read_keys support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/pr.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/pr.c
+++ b/drivers/nvme/host/pr.c
@@ -219,7 +219,7 @@ static int nvme_pr_resv_report(struct bl
 retry:
 	ret = __nvme_send_pr_command(bdev, cdw10, cdw11, nvme_cmd_resv_report,
 			data, data_len);
-	if (ret == NVME_SC_HOST_ID_INCONSIST &&
+	if ((ret & NVME_SCT_SC_MASK) == NVME_SC_HOST_ID_INCONSIST &&
 	    cdw11 == NVME_EXTENDED_DATA_STRUCT) {
 		cdw11 = 0;
 		*eds = false;


