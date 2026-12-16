Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436249;
	b=iOA1Sj2X3KL1DJgCrfM6UJWR91xrrFd42axCwMux4USkWXb0j8qRiWRjj/3610+g4deZ
	 gTyaMfhwSJdyP7uv/xKxpTR+ARsWZf2gZ2zU6YUZYaKtcbadNQUeSasEOtNey6gw2AlFx
	 lBTgF8SU++vzfXAhjN1FNlFefFnjSUFdhVlMd0vbnjMRKJcTa7cTxLhTgur4FRlAxGp97
	 htfirwK0Q6H/+itSlEWAgbA/AtLdab6x/uKz+jrDo1kIYn0L12PLy5TgxYiWwR49OJYqu
	 FpaPdnnPDns1H2bynluBhA8wXp6k/CMhdUhEE3Yraso2hlyhztXA64FeC6G5SeSyU1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=77lJt6Z0BHw9bCAFollbuKF9OLAjcgsd4cs89Pit5MY=;
	b=tTdct+GxViD76SXesG7zSqIQHmDZ6iQExe7BPB4e3V3CS48nRjzxfzwCsw2rZJn2TRva
	 HZcIi7RDEL9YyO633dqhnh/ixVwMTDCSJUNcxM8FZbx7q1nULD9sOixeomZ1v7YClGUln
	 5zcHg4xeICKMnQKpAnF0repeVBa/10iy0c/w7MQFuxrJN3H7l31ADdyszsV1ZFyfdWA8k
	 VoH8BYZddZ5t56ryN7NDbXjEuE4uU7MKhWtD67/vj/3jRY97LcKWDe2kiq2ae3gM2f5+n
	 1nwCwUfp2WYO/TF6/ZkddMgV2QNhQsOI/9GCCvDTAToT27C1GbRi8ud5g2qRqiS70Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RUJeIWyU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B498606A6BA;
	Wed, 16 Dec 2026 15:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RUJeIWyU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 773281F0157D;
	Wed, 16 Dec 2026 15:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436249;
	bh=77lJt6Z0BHw9bCAFollbuKF9OLAjcgsd4cs89Pit5MY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RUJeIWyU39LPXcngXEQdaW2J9VGyaIeqP0b8f2GHQJlQ5OBP+Yh5gRjQE9817f78B
	 35s7VNC1Rf4AgnIzRHNfEot1YQYrdfuPwImxG1DCE5DMhb+IYqFdV7vIKAxp639g5I
	 IYtyJ/kVPOWmFUD+O9xj0lIwnuRieA547sbl+HL0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 0940/1124] nvme: trace the Set Features Save bit from the right position
Date: Wed, 16 Dec 2026 15:51:21 +0100
Message-ID: <20261216145406.354073873@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit 14524b11b49ff2e9154491a415f78b9f313a94de upstream.

The Save (SV) bit of Set Features is CDW10 bit 31. The trace parser
masks byte 3 of CDW10 with 0x8, which selects the reserved bit 27
instead, so the trace shows sv=0 for commands that save the feature
and a nonzero sv when a reserved bit is set.

Mask with 0x80 instead.

Fixes: a7b5e8d864b3 ("nvme: add set feature tracing support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/trace.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/trace.c
+++ b/drivers/nvme/host/trace.c
@@ -77,7 +77,7 @@ static const char *nvme_trace_admin_set_
 {
 	const char *ret = trace_seq_buffer_ptr(p);
 	u8 fid = cdw10[0];
-	u8 sv = cdw10[3] & 0x8;
+	u8 sv = cdw10[3] & 0x80;
 	u32 cdw11 = get_unaligned_le32(cdw10 + 4);
 
 	trace_seq_printf(p, "fid=0x%x, sv=0x%x, cdw11=0x%x", fid, sv, cdw11);


