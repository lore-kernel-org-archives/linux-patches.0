Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432927;
	b=D+GBJctXh22J3Px5FmffnzU99tlLiqojRd07iJBtj7EbbVIIZ2Iah2MtdVjkXWz+vAG6
	 LUw7xqWhLL8iWfq7kXzVS63rj8BJPwXmHZVEnoOtktZay4JvVgWIhUym078myBTThTFy6
	 HPZeCXSkmvpRRNu4qpb4QNmxlhUrBkTbaZ8ieOMrQ+Bx/jotOMfWLIK0bmIgUx9Lx5/wJ
	 f9oYI40OyuZKZ9lJ8tI3XWwA+tcfeV9hEU6aCoFk4sulfJHGAJNNXqoOscLYDxqtry9BJ
	 HDwQI8pBT7+07tTE+zjxAF9mANbSt6wBQmiEuju8I5Hg6CJon4WWRGhAYeWo6yE8J8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pvry9Cyu3zphH/rlKsfmp6rnomMTFhINFVsLxmRdSgQ=;
	b=ojDx2uWzgRzpBye7Xe0Syqhhzf79tJnBmTg1+HojSaIEPCx9jVNynhmO1o/kz4JlIC1G
	 W7F5/BfuQSERTyteWPFO4RFrcDbGxvZDemCPCXyRN9Mmt7yPTqSpfB+647D1VisEctFH8
	 +qIU3w1s9XBVAlFQPoQ7cQrAnTdmzFR8qEHZ6BIbnRmWbxiZS9J4EKTExptOI5xYSVyiw
	 FtKufxwpw9E5SvAd8Y3vDVXw+vD6HEXeXZ6C6EK0sUTUwYn86na9cH7MulkKraQNvQ9Xx
	 BPyquubczjigGAPJiHpkyQQV6wSeEX6FHi84K7kV0zwv05jpeV0KLpTfMidhLwBUu5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wiK9wpsD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABC2606A32F;
	Wed, 16 Dec 2026 14:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wiK9wpsD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3566B1F01562;
	Wed, 16 Dec 2026 14:55:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432927;
	bh=pvry9Cyu3zphH/rlKsfmp6rnomMTFhINFVsLxmRdSgQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wiK9wpsDfvHm8O4D1gduoAmLaXJDgcoKOBt+o8reO3sQZxeMEmm2q8yUZ2Ftf7+ce
	 q4O6sIr0IQVHNFbcBnb9tulj6UC4b6uznKGVZkHxIUwIQVHb2tqohdpkBfEj8oFtAx
	 k+hL1t6MwX2ftmzGq09/5oyMbEdGG/JAdluhgbg0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>,
	Sumit Garg <sumit.garg@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	Harshal Dev <harshal.dev@oss.qualcomm.com>
Subject: [PATCH 7.3 0023/1124] firmware: qcom: pas_tee: handle a NULL resource table
Date: Wed, 16 Dec 2026 15:36:04 +0100
Message-ID: <20261216145343.285640095@linuxfoundation.org>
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

From: Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>

[ Upstream commit c44eef6401b625f292f51e854e5a829e2e6748e1 ]

Stopping a remote processor clears its cached resource table pointer
but leaves the size set. On restart, qcom_pas_tee_get_rsc_table() copies
from NULL when the firmware has no resource table:

  pc : __pi_memcpy_generic+0x110/0x22c
  lr : qcom_pas_tee_get_rsc_table+0xf0/0x244

Zero the input size when the table is NULL so the copy is skipped.

Fixes: b6f7978da0c4 ("firmware: qcom: Add a PAS TEE service")
Signed-off-by: Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
Tested-by: Harshal Dev <harshal.dev@oss.qualcomm.com> # Shikra
Link: https://patch.msgid.link/20261006064747.2454980-1-jorge.ramirez@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/qcom/qcom_pas_tee.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/qcom/qcom_pas_tee.c b/drivers/firmware/qcom/qcom_pas_tee.c
index ac33a00687aa1..a52a7df385ff0 100644
--- a/drivers/firmware/qcom/qcom_pas_tee.c
+++ b/drivers/firmware/qcom/qcom_pas_tee.c
@@ -230,12 +230,15 @@ static void *qcom_pas_tee_get_rsc_table(struct device *dev,
 		},
 		[1] = {
 			.attr = TEE_IOCTL_PARAM_ATTR_TYPE_MEMREF_INOUT,
-			.u.memref.size = input_rt_size,
 		}
 	};
 	void *rt_buf = NULL;
 	int ret;
 
+	if (!input_rt)
+		input_rt_size = 0;
+	param[1].u.memref.size = input_rt_size;
+
 	ret = tee_client_invoke_func(data->ctx, &inv_arg, param);
 	if (ret < 0 || inv_arg.ret != 0) {
 		dev_err(dev, "PAS get RT failed, pas_id: %d, ret: %d, err: 0x%x\n",
-- 
2.53.0



