Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442166;
	b=DEsnmXlJTNjiiqPhjcF1oTDWqlgcAirwHHulr9ILEI5qvv9PU3gLTijLkVT+HI7heK4I
	 +FUtW5GbcT+NkVMaJIzQQ/7MbPYMN+RABTdqpS19zUqsqyS8Xjq0kbC/0brJpvY1wVbce
	 3J48vqCTcq8dbdOxvlxv+TQgWtWoGbc3v15viTINWp3NZteqocuOS9BoO4PhBcalRZZoo
	 OBArns6AhJ+69PSJmSWWdvSq2C6VJgCxjXnTfFWgSv4f2uC5EXjT8CgSi/OQIabQp4mBQ
	 eg5rYZql0ghNAQ8X5L37nnN2kjzBg/TK4KBE2ipPFByrAQbJdSyodjYbTF+ZthTK7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pgO4HEXcogBTgtovhtcCVKdIvYzPA6C5RIr4e70L40Y=;
	b=hc4eQ1GjTO56EHZkjUcWJzA9PFW0CTvTjw8lo6fCvJzgQxb6/ox2vvk8uSou6fzfGIfw
	 MOrOgrfHaW2kSI2q4RU6UgU6fF3oZJObcuVP7VPWWWnlOrYXxXIcRDpOisUUcr2pSRCJ4
	 QxDoPt6DL/5ITlOao8nDIEPJjxFskj+txfXJB5F8m0RuG9X30ITukN1+AUnR1d+4oT0Ph
	 EefMlIaN8QWo3Bnj3g/+p0QJdcfQzQ5ODrhcWALbROlUxFjC+0fZiGHBVjN1nysxhkqgP
	 gSLh4xbmBqVntyVVEE3x5Y/LZNxnM9mUCNfOIg4LJ8PgbzbEIwTKqL9oUKeDH0H3Ufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Va42t0Mf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB08606A31D;
	Wed, 16 Dec 2026 17:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Va42t0Mf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9691F00936;
	Wed, 16 Dec 2026 17:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442165;
	bh=pgO4HEXcogBTgtovhtcCVKdIvYzPA6C5RIr4e70L40Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Va42t0MfXF0H9w7+OCLH1N2QZ7iyCfTUHVA3p5TmVnZtoNarsXMpit1NXIAa8zaRL
	 lAsjriuk8ypH2r2iecyaUJt5Z5iIYCfSv/u0QvbkhDtFPdp/XT0OIRcfQ8lR2j+O19
	 UmKNWnl58kLAdwLLQWo+qUEAWICOW/Sm/U7bAiHA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 685/747] nvme: mask the status before checking for Host Identifier Inconsistent
Date: Wed, 16 Dec 2026 15:52:35 +0100
Message-ID: <20261216145323.800047717@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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


