Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384912;
	b=bbBFq4+xoq/mFzGxj4R4uUCGtmRQdkUZX2zIzTNYDanbjj4naRpWJdiB5IAIHJrMcICF
	 4AcuEiNn2dcL2/ThXd7sb+3B8J9Kr6lApiVX18qguuyVDRq7mvO5Y7Wh9YEzWjKOEv0Rk
	 c+6GN/hX1LhHLgJFZ/xp6/fOxo6cyL7M+Bbmi69773SiyFtwBAhz1JnrKz4NTuoa+uNXJ
	 e5BNqiyCdY2jksZAI7i7e2MZr6ITR1LPZtP5R5300Kahj75hLvx4IMNZUw5BRLwGYaBPn
	 LiarukDIXdDlVA9SP4gGLvNxWKygNoKMBiOacV42viQzbdmU9pocEW60Rg5VVSYXcuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I68rEgNwD0LrOp+aPJ4GhT2jdonaxAaITvyTzusuQE0=;
	b=cE3PPdMIURwlQl7hdJTxU0UDffKo0uc2VvaWzl3YYPf7iaHGdydff1LiQNwZaSJ05vqV
	 A8xZVA6qv+TKjpxkRO+BOvJ/OrkCnulesbP5cY4WwiN6876nPgosDTuyje/zEIrNeXCAx
	 nUAXTlmsnciBPoCG3RT9XX/E6Csu5t4XV2YqpLQHt7Le/TMiAMo5/4eDkJ2G466oz4HJ7
	 zhlquFQhVmUtqGOpjn7lgW6+tjGDZDAuuXTSx8iXjA/QfQF6fNxaZQPcdMdiU6btrNuSJ
	 4wAkILKQJ2f7RJXHYU2V1XUjlZpe7rrmQctm7IV00jgrLiafuTeQyvCQFW94q8WnOSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N5cxnrIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A8DE606A322;
	Fri,  4 Dec 2026 11:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N5cxnrIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F541F000CE;
	Fri,  4 Dec 2026 11:48:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384911;
	bh=I68rEgNwD0LrOp+aPJ4GhT2jdonaxAaITvyTzusuQE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N5cxnrISk1lTMfZwSrw6enDGVasyvSGbpZG+ULqPcSW21HR3x7qB2Zwk1chc9w3Om
	 C4d7B0OW/M63JVNTXFcyYirgQs2/Zo2YckSxaNdRXI6o3BKUqzga1g3a+OKmr5NBxF
	 BHpa4+Sw7TKUanw8SgziXbVn6WZEGL63sP0nTXpo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Huisong Li <lihuisong@huawei.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0345/1167] ACPI: PCC: Free channel on OpRegion deactivation
Date: Fri,  4 Dec 2026 18:56:12 +0900
Message-ID: <20261204100710.976734611@linuxfoundation.org>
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

From: Sudeep Holla <sudeep.holla@kernel.org>

[ Upstream commit fa9c7ee692988edddc1da74bc5257d53dd3c7130 ]

ACPICA calls the address space setup callback with
ACPI_REGION_DEACTIVATE when a PCC OperationRegion is torn down.

The PCC setup callback currently allocates a fresh pcc_data and requests
the mailbox channel before looking at the function argument. If ACPICA
deactivates a region, this can leave the existing region context and
mailbox channel unreleased, and may also request a channel during
teardown.

Handle ACPI_REGION_DEACTIVATE before allocation. Free the PCC mailbox
channel, release the region context and clear the context pointer.

Fixes: 77e2a04745ff ("ACPI: PCC: Implement OperationRegion handler for the PCC Type 3 subtype")
Reviewed-by: Huisong Li <lihuisong@huawei.com>
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Link: https://patch.msgid.link/20260922144302.3847593-4-sudeep.holla@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
[ sashal: Replaced kzalloc_obj(*data) with kzalloc(sizeof(*data), GFP_KERNEL) because the kzalloc_obj() helper doesn't exist in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/acpi/acpi_pcc.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/acpi/acpi_pcc.c b/drivers/acpi/acpi_pcc.c
index 683924a708ba0..04bb232603965 100644
--- a/drivers/acpi/acpi_pcc.c
+++ b/drivers/acpi/acpi_pcc.c
@@ -55,6 +55,19 @@ acpi_pcc_address_space_setup(acpi_handle region_handle, u32 function,
 	struct pcc_mbox_chan *pcc_chan;
 	acpi_status ret;
 
+	if (function == ACPI_REGION_DEACTIVATE) {
+		data = *region_context;
+		if (data) {
+			pcc_mbox_free_channel(data->pcc_chan);
+			kfree(data);
+			*region_context = NULL;
+		}
+		return AE_OK;
+	}
+
+	if (function != ACPI_REGION_ACTIVATE)
+		return AE_BAD_PARAMETER;
+
 	data = kzalloc(sizeof(*data), GFP_KERNEL);
 	if (!data)
 		return AE_NO_MEMORY;
-- 
2.53.0



