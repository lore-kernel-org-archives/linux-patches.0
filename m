Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384359;
	b=fGG7dbBOwD18pPMRfM+DiobVhnoofRUhHPIVAa9OIMDnx/7oGQMGcpw84UnZmFYgANid
	 LeV/Stvrxlb39DxvdhQtTmM21Y0PEnR6JfuPinOLE4FsD3LQWlVy9knKGX7h2aUI3oXq6
	 iC2Bp47oSUzuXd9uuq1sAe0NfIswJCrf6H1a2bwkPVBGoLogLITAJlJAA089o0nbXTMnY
	 b4rQwC8wwh0XML7ZFIixwC6Z2fCM5LmsSuelbTG1Bydoqs2cl5fOzbKQsu7bejpxZwt5p
	 syKdmRiBqhCjPeHmQL8y7PHCWjC+gqxhxFvmcM++SpEV1x8DVvfMT1Ig0vdp0oOGzrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EGqqDWhhxremtam/27ZBAJGcflk6tOm53qwuiH9d+XY=;
	b=xh1IYj3NQh0vY+NMtNMhu5oxtJchFoXGXiixqwM43qpHzXQrf7x/6ALYbUJB03kb8vyE
	 1iRf3lHWb7pIMRZNOChEhEo8U/vHw6R6mPGCBN1pTM7tyilyGZgQZMBhLLtmrzPFckH7C
	 nG00NPKrXB4LtuRdP3sZwREV1z14/8TZbGIA+rge6+JtPcYhCVEsfxt+zeX1tKtKwg/+J
	 EQO1V8Lj1EGcIzudcqh6GK4aXw6K/a4tJG9akL/14yK7i41FFfOGv9NlxtRge0UZOJc0+
	 pU+O1GSNoi2xIeCjJUzCqNARZb1pV8Fqh5AYrjUs3LDQOVkDKruIgLt7dq+zuPuqV2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oL7YQ4uO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E43606A699;
	Fri,  4 Dec 2026 11:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oL7YQ4uO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B62F1F00937;
	Fri,  4 Dec 2026 11:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384358;
	bh=EGqqDWhhxremtam/27ZBAJGcflk6tOm53qwuiH9d+XY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oL7YQ4uOZR1bcUWJ/LGqT4G6NHmdbMh42hmttFJwQ15lwnUh1gNPjNoaxxRnXPZFJ
	 SlWC1V18xl/hlSAGsNo2uMqNu5lVpszb4Ws6WY89OGDKSicpWOcLQU1eRIlXAs9L1f
	 lkZu9BIiB+pQ2S89cUZm9ouVNzRS8cprfo8nhAoA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Catherine L <catherine.l@intel.com>,
	Kiran K <kiran.k@intel.com>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0118/1167] Bluetooth: btintel: fix buffer over-read in fw payload
Date: Fri,  4 Dec 2026 18:52:25 +0900
Message-ID: <20261204100705.165844558@linuxfoundation.org>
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

From: Catherine L <catherine.l@intel.com>

[ Upstream commit f92b7bca985205082c86140d0bd7c86c5be00efc ]

The firmware decoder cast fw_ptr + frag_len to struct
hci_command_hdr and read cmd->plen before confirming the
header and payload still fit in the remaining firmware
buffer.

Add explicit bounds checks before each dereference:
1. Reject if the command header is not fully contained
   in remain.
2. Reject if the full command including payload exceeds
   remain.
3. Log the offending fragment length and remaining size
   before returning -EINVAL.

Fixes: fbbe83c52bc0d ("Bluetooth: btintel: Create common function for firmware download")
Signed-off-by: Catherine L <catherine.l@intel.com>
Tested-by: Kiran K <kiran.k@intel.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/bluetooth/btintel.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 6aadd6547970d..10340df63009e 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -1070,7 +1070,29 @@ static int btintel_download_firmware_payload(struct hci_dev *hdev,
 	err = -EINVAL;
 
 	while (fw_ptr - fw->data < fw->size) {
-		struct hci_command_hdr *cmd = (void *)(fw_ptr + frag_len);
+		struct hci_command_hdr *cmd;
+		size_t remain = fw->size - (fw_ptr - fw->data);
+
+		/* Ensure the header fits before dereferencing */
+		if (frag_len + sizeof(*cmd) > remain) {
+			bt_dev_err(hdev,
+				   "Firmware buffer overrun at header (frag_len %u, need %zu, remain %zu)",
+				   frag_len, frag_len + sizeof(*cmd), remain);
+			err = -EINVAL;
+			goto done;
+		}
+
+		cmd = (void *)(fw_ptr + frag_len);
+
+		/* Ensure the full command (header + payload) fits before use */
+		if (frag_len + sizeof(*cmd) + cmd->plen > remain) {
+			bt_dev_err(hdev,
+				   "Firmware buffer overrun at payload (frag_len %u, plen %u, need %zu, remain %zu)",
+				   frag_len, cmd->plen,
+				   frag_len + sizeof(*cmd) + cmd->plen, remain);
+			err = -EINVAL;
+			goto done;
+		}
 
 		frag_len += sizeof(*cmd) + cmd->plen;
 
-- 
2.53.0



