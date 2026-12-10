Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910313;
	b=DbGAVMXg3lXtMVUtEZEzR9U50UuKipn5OHRi0Y1CZDqHALVU9WWQUsroQdw2Bwo6zYMr
	 ImdIQEf7+XL/7cG7OYL5g4qLNGGlBw8s7djoTgwIKekzKR9mZTcHukn26yW7sHQDDOABY
	 7MPfRG8S023RAch25ySm8mtGogthXAl8j2cdBEctZ5HQUuZVtqJEpca6qA06EvxTvcn/G
	 QMdDIvnITOgVcRnBrlBP/r0D6WgC9UitqDJOTDcWdokCTye1fLfyLlOfWJNWXPLPkYJtb
	 D/7Erolry9mJ1C7a8UA13dTPeZWv03zJXBmH4c5JSQaJ8LJuCUEvefYzQQR917vIXpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dq3B4OA3yWbX044b+ryA08kGMsiw7W5Z+icpKgN9Wb0=;
	b=MmdwPHoALZxfqkZQKzt66YWjEK06Zt3cTZiAEBBWbFge3wvk3YieM1JdKma/uiOwUeYy
	 6XmaKM7nNymkxYikDywxkSZD9tHsiqQrNyGi30ZNsWLZzPZ0Q1qTSbQZ5fIDs1SjFqvba
	 +CkUtqfzZJvrtiWDaZy5kGAj1+Stm9tv0VJGQSgq1iIA1sCdi85tnCwVV+9Un2aYM8+Ke
	 Xx1yCBX5A+SkKpS//FI0+ZzbZHdkh9CPRL84p3KFJk7jcsYR075LwM9tj5P0QzN2WZmhw
	 z654LxmGiYQmNKESRCivzFy972Ir13NvRt+LLUjpJVkxKrBA0SRIbM55S5EEZTt0xng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O1MjAzlm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544FE606A325;
	Thu, 10 Dec 2026 13:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O1MjAzlm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A58551F0092B;
	Thu, 10 Dec 2026 13:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910313;
	bh=dq3B4OA3yWbX044b+ryA08kGMsiw7W5Z+icpKgN9Wb0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O1MjAzlm1y++jmI4yuc1Gme7vBX1D3Lwca2hFuI75EO6q5Bxub2UyUAJmTuUTDgVl
	 tlkeaz9PXb5t2SXwCANyHJn+8aJMumPOvi6HkgZDnUB0s1CNzXxJIhJOE1Y2OK+/dg
	 DorMkRmfsXiqNzVrimq+NX0ZsPeatxkf/tqGvlNA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 067/509] nvmet: read CRTO from the capability register
Date: Thu, 10 Dec 2026 14:33:34 +0100
Message-ID: <20261210134025.109670272@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

commit 103d47f2e192d86e97f837ffeb9f6c94d68fcaa0 upstream.

The CRTO property reports the controller ready timeout, which lives in
the CAP register. nvmet_execute_prop_get() extracts it from CSTS
instead, where only the low bits are defined, so the property always
reads zero. Any host or tool that reads CRTO directly then gets 0
rather than the advertised CAP.TO.

Read NVME_CAP_TIMEOUT() from ctrl->cap.

Fixes: 1e058089d28f5 ("nvmet: implement crto property")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/fabrics-cmd.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/target/fabrics-cmd.c
+++ b/drivers/nvme/target/fabrics-cmd.c
@@ -69,7 +69,7 @@ static void nvmet_execute_prop_get(struc
 			val = ctrl->csts;
 			break;
 		case NVME_REG_CRTO:
-			val = NVME_CAP_TIMEOUT(ctrl->csts);
+			val = NVME_CAP_TIMEOUT(ctrl->cap);
 			break;
 		default:
 			status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;


