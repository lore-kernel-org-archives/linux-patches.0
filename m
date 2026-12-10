Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914493;
	b=q9bdVyfEIEKqnctxbDdIWBBNY5iG7IR03B3VYoLW878NvrQ3JO/RP3ACTh1STGyFc/mm
	 A8f7rpXcdtFlbm6ithvJzH/8SSwy3M2Ugg+L71YT8lipfQxP5YWpJZrRmWcFrecRAW/fx
	 m7pJwNBh1dRsifYrz/VSPATGIVe/0av0hgE3kjPCPk0J9UP02yiS5PaCa+eyzwfeyo7so
	 l8a2sjS2TbVrnOYpWrNW4xkHKFTXsl1njy5Dp/wC+TYpr4ULVxH3KYuCKgyu00hR7eLFp
	 zwqgE+o5zHTHQSui23L3UYN6VJDcgR5RXL3TLoHAaYNx4cdvkyc1BIxuIbPDEI+97YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rkDVkRC559e/iHBrdaTSZNW49NJRNXkciviPBTQ1cZo=;
	b=pqwOjOH1EAITIZ8JaOf7qJxLWkDS3ZK/f5XQDEQvFD6MKCyXlLobohPGRSdZglfK/syN
	 DkoHvpP5yYiPe55BiC9CUKOH/Q/4dVb3FeLcTCiNkT7LPW6W2wE5x/8vORMs6PXgD7rzg
	 6CZLXoKZtj6sV7tbFuyUhKTLhWFRW8/ENQcxo2EEtKSPWah9boU4AqThc0hSi6gro4Oy2
	 zKTfmoXuYeMOdu16sMamwNYOEpDxWY31zhjREKkRlpDN06PhlANFnmOaqqWpzVGivjpf8
	 vYssWfr96AQHRWPMllheHCVMov1jawr1n8mnVVeXvkTMB7WiGINcp4Y8zpV54QCXALQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJP3GvdX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A12606A31D;
	Thu, 10 Dec 2026 14:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJP3GvdX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A4D61F0092B;
	Thu, 10 Dec 2026 14:54:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914493;
	bh=rkDVkRC559e/iHBrdaTSZNW49NJRNXkciviPBTQ1cZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IJP3GvdXTtC4Af6w9XgufSVQgyKTU/SO/ZXytXp1inUFsJ9ljA03vdV9dRnEOmFTH
	 JlyucxmZo9NWCQgBtYi/GpF4+elnUu4exFXiPbj9+kOmHx3XB6PEwLT7wDSOU7OQNq
	 67SCD2LlPBV0WRbIeP6v0jYFm1YaSy81DkO5jaF4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 287/592] nvmet: use scnprintf() in the passthru device_path show
Date: Thu, 10 Dec 2026 14:35:58 +0100
Message-ID: <20261210134039.727980942@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

[ Upstream commit 24ceb59772a29ae70b5f0f23c4835f00310d1b41 ]

nvmet_passthru_device_path_show() returns the value of snprintf(),
which is the length the output would have had. device_path keeps up
to 4095 bytes, and for such a path the string plus newline does not
fit: snprintf() stores 4095 characters and the NUL, and returns 4096.
configfs then hands all 4096 bytes to userspace, so the read ends
with a NUL byte instead of the last character of the path.

Use scnprintf(), which returns the number of characters actually
stored. A path that does not fit now loses only its trailing newline.

Fixes: cae5b01a2afc ("nvmet: introduce the passthru configfs interface")
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 5c77a56a60644..ae9bf00af535a 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -872,9 +872,9 @@ static ssize_t nvmet_passthru_device_path_show(struct config_item *item,
 	ssize_t ret;
 
 	mutex_lock(&subsys->lock);
-	ret = snprintf(page, PAGE_SIZE, "%s\n",
-		       subsys->passthru && subsys->passthru->ctrl_path ?
-		       subsys->passthru->ctrl_path : "");
+	ret = scnprintf(page, PAGE_SIZE, "%s\n",
+			subsys->passthru && subsys->passthru->ctrl_path ?
+			subsys->passthru->ctrl_path : "");
 	mutex_unlock(&subsys->lock);
 	return ret;
 }
-- 
2.53.0



