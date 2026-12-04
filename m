Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380083;
	b=FrllElCkKGRfch2E6XsNASgjbpLoP2dg5daH1TsRA7bdADezITxMhO1LRcyIaMGLAXW0
	 cQeZ6uXAMmi+v1uoG5Z2qtNGUloSCGe0JE3+wuhHe6T+c8jqp26NtNHHILWvkdNbQXtgJ
	 Ec1bKuyziqTv49K8wdhwS1CRzHEnVUZ7g4PmX1MUwQRmyQWzKsTgI2N/MWKrJ6LatXur5
	 E6/T7DQq9AoR4yapqA2ksb2HqVy7Jq/yyWcxxtoGc8JzQhaRBDsKERibT1XCYTJarbkbR
	 HU5vBrQaZ3+l6wRGUdBjGNh2B1EoDg+NK6gbqKh/WkY/Kxx9RRmC+GJyIXYvH2yqJXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CxfRD74N+BuYu3JhP47Kv/VEvlU7KjTRPVI56myAFug=;
	b=VgO0niAea9XN37O5ao/8Fhse71yZ68B7/hPfaJ+tuPZcBJfzcSafIaErtdPNe+5g+kFp
	 SUHbXP1gPYw2M5AUOoaKhFp37oevKt7UyU0+UNG3j4TDUNSkMYZs5cg4guvYNg6+gytVy
	 asIeaX0FAhQcOvKnT3ahxCZYewk9DYz5FItXYIol7UF/NRb2imCkKnhNFgqipMTa4RjVQ
	 hOBrUUA2JoFum6oRUyYbhCsvYOeb+MjZVxUIwv1TbDhS3PiXqxhvvjuSg8ijM0fER2IKf
	 1JQk7ezFJRi/Dkx39RTxH892WNc8tpvEuLf90XTcHdne/z1JZN1c0HClRJ6Mw/Q6gDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=efwFgnm4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 650B6606A33E;
	Fri,  4 Dec 2026 10:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=efwFgnm4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D33931F000C2;
	Fri,  4 Dec 2026 10:28:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380083;
	bh=CxfRD74N+BuYu3JhP47Kv/VEvlU7KjTRPVI56myAFug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=efwFgnm43srgcN6QhWZ5E5I0ZjDvuR7vjSZ6cFVEZsYO3385Fk6gvaIKqD5QcA7c/
	 qpYql7lFZ3v3A4IYFHxS6YmWuGPtqYXRyzwfQyoJ8nfFvOHsbbORYbTWipvG7HZz9I
	 COD6K09MEiaQZ7131QFVJxIqlcYooHQFDttEvYjc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 118/742] Bluetooth: mgmt: Reject zero multi advertising rotation duration
Date: Fri,  4 Dec 2026 18:59:42 +0900
Message-ID: <20261204100638.263309373@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit 4e0dc0523bd98adbd45ce1c66dd1a96d4f6a3ec9 ]

A zero def_multi_adv_rotation_duration makes
hci_schedule_adv_instance_sync() requeue itself with no delay, spinning
the request workqueue. Reject it in Set Default System Configuration.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-24ecb695-0c5c-408a-a016-a980c3115e95
Fixes: 17896406ff35 ("Bluetooth: implement read/set default system parameters mgmt")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/mgmt_config.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/bluetooth/mgmt_config.c b/net/bluetooth/mgmt_config.c
index fdcc752c6f13f..ef1b8da539903 100644
--- a/net/bluetooth/mgmt_config.c
+++ b/net/bluetooth/mgmt_config.c
@@ -224,6 +224,14 @@ int set_def_system_config(struct sock *sk, struct hci_dev *hdev, void *data,
 				MGMT_STATUS_INVALID_PARAMS);
 		}
 
+		/* A zero rotation duration would make the advertising instance
+		 * scheduler requeue itself with no delay.
+		 */
+		if (type == 0x000c && !TLV_GET_LE16(buffer))
+			return mgmt_cmd_status(sk, hdev->id,
+				MGMT_OP_SET_DEF_SYSTEM_CONFIG,
+				MGMT_STATUS_INVALID_PARAMS);
+
 		buffer_left -= exp_len;
 		buffer += exp_len;
 	}
-- 
2.53.0



