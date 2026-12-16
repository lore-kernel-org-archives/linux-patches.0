Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436117;
	b=4nE6wS2d+1ELEJ8Gcca3075gtNL+dnyfEqAC0eLXonToxykEFBuoS2BrcCr9b/nlMl1l
	 KV85W3gD9TBCxHtpU1VTf3gwzUfAQJtA9ADZv9mFnNXfjrt1zzWzd6UI0/kmsyr7SvRPo
	 C3spRKo9pcqlIefygMjJ+UEGpjN57FEEWMs27donUPWpOmVZ5yF+n+S5T6DCM6qBZZfe7
	 i6R9sC/ukFTR+udv6rnQ9Qe9teCrIYT1dblrqWM5f6//tT3bqJuVoA5ilWbqEJKjUXdzD
	 /dmFO+mknHivan0DbLurcDlsnqhK9QK1QT8dcWlhs6NIOVp4Q4Nq0993MLrOfn+DKeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436117;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e/h6CEwcsdykpiNiwIAGZN4/0eF6gb3ECbvqfMg4XqA=;
	b=VR0jGkwo+smrCddUIiZQK3s7FABsBa8/baes88QSVFACLnpWUDRq1nJAJuLS7PC7o0cl
	 tuQt+tkrPnG+TW5a7HFujZSoHRnDZW8HrHfQTYg3/CyMvDVCdts3xT1ifHY0Uz7uzs0Al
	 yFPMXuTyD2Me371IhSz4QgzrwpGTmr9qHskw9tzDPKKYWXApITG/5hnooNpL83ZmqjEJE
	 IBQ0Vbd++ANMua71QHSXPA/SUB8sbwMtJq8rxS26+IKjmXJe2mFV/FbYN5SQzEIbQJUWI
	 SJ/mQfG/lU12yXVajv3Kn4JQasGd5YJOg/vZRNQD+rPPliraBJEMiUxxvQXxPWreSxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2mksZ3nx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6118E606A320;
	Wed, 16 Dec 2026 15:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2mksZ3nx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9DAB1F00936;
	Wed, 16 Dec 2026 15:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436117;
	bh=e/h6CEwcsdykpiNiwIAGZN4/0eF6gb3ECbvqfMg4XqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2mksZ3nx9TImvYFUrxbtAswEQwsznbKloAXnJ6eFDDdn0Okp0HMdGhD25Ma8KguSF
	 SOylnIuV0nA8e208Bt7d6+2bTmn0mj23QyhHW1IXNERNRT3maJnCD2wwb7segpsBGI
	 /nkEJ7azLZbJgqzKzEnafyPCd87H4uBcfDCK57Mw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 0939/1124] nvme: mask the status before checking for Host Identifier Inconsistent
Date: Wed, 16 Dec 2026 15:51:20 +0100
Message-ID: <20261216145406.326269461@linuxfoundation.org>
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


