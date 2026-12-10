Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917620;
	b=sdlmlzwEXT+BY1S1M2SKwZLMJyNdZLSsUNUKnReB8yeLEj1Ar0RtTNdv2rIc+wKerftG
	 UZHOciKY2g6LVpQ6Jl42idYgRL89kZyESdNv85eg9fjOhmzTZuSnZg1xKXe1gRukPR9bO
	 5lvL7Y3yneslTwcuGVBafDqh+n2hopvmyn3ENaatItXSbDkMX5jnD8/Go4HcgOXXwSjvC
	 t9ofYmj5IJbaVSUy+BZKPCkcmSn2KSx8fKBuCslNbyTddtqwhbUJjrhytlbT3EA0qdwcn
	 OZ68GbfAfKqqj7NTZqSOz5uLgT7I6IpTZUMAJgS1disUkohrYLD3dLl439e5uO5W7XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oa68XtHopvDvTJZbcZSTjluNCzWo3Ec8Z9/RzaBLYG8=;
	b=Y6QBmhlJgs3hdvkjKGTibyH1UhE06Fj/iiK4sNMkGcq7i6uvp3c+0X66B/uI5JVMeohm
	 KWBHK0pI0e+nf4EReQZ8RzYc3B397fhkEfRNQYkkej4lOs0Jjb0/8QKCTYKSBo5TyhYNI
	 HdBeSrUYWrBwVNVwU3OwcQv58P1DbBBnbD4mzW/IkJkfeKQsQmKD4ghung8Ri8HAEX752
	 EFDijCUgSBDi2i2H2GxYgA479MZNTR5cv7MHQpTZmxqlEFJ7lPsIj4Qnppv4JSuVuFKiF
	 foARNiWnNCHOtxrYZf5w0Eh6Z5Hq8cZW9VkZUN8b1sVO/psfntMulHFfA3y0OUYPIBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FQFjzAaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FC7606A69F;
	Thu, 10 Dec 2026 15:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FQFjzAaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 333341F00A06;
	Thu, 10 Dec 2026 15:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917619;
	bh=oa68XtHopvDvTJZbcZSTjluNCzWo3Ec8Z9/RzaBLYG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FQFjzAaJjvVmyuk7CUDqtWJ9GqGHyakoYRbeywXCqxalVj26lIR8AXyzvZrZhAk7T
	 AUNarRdNI+y56BocUjG0C2b88o4V2mx5oJxnjhP+y4UkcQmSYAPth8x3BZkktP7+1Q
	 zVRj9S42pFGOdddDk97Yy/iivRw6R0Opeq+1yxvA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 294/443] Bluetooth: hci_event: Validate sent command length in LE Set Ext Adv Enable
Date: Thu, 10 Dec 2026 14:38:17 +0100
Message-ID: <20261210134027.924546225@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit ad7c1f067df2772d73a3a34218a8f5db57ceb41c ]

hci_cc_le_set_ext_adv_enable() read num_of_sets and the set entries from
the last sent command without checking its length.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-42bcc244-62e6-4295-802c-f9a512ca49a3
Fixes: de181e887ac2 ("Bluetooth: Impmlement extended adv enable")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/hci_event.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 8a93fd65b9704..dee18cbed98d9 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -1609,14 +1609,16 @@ static u8 hci_cc_le_set_ext_adv_enable(struct hci_dev *hdev, void *data,
 	struct hci_cp_ext_adv_set *set;
 	struct adv_info *adv = NULL, *n;
 	struct hci_ev_status *rp = data;
+	size_t len;
 
 	bt_dev_dbg(hdev, "status 0x%2.2x", rp->status);
 
 	if (rp->status)
 		return rp->status;
 
-	cp = hci_sent_cmd_data(hdev, HCI_OP_LE_SET_EXT_ADV_ENABLE);
-	if (!cp)
+	cp = hci_sent_cmd_data_len(hdev, HCI_OP_LE_SET_EXT_ADV_ENABLE, &len);
+	if (!cp || len < sizeof(*cp) ||
+	    len < sizeof(*cp) + cp->num_of_sets * sizeof(*set))
 		return rp->status;
 
 	set = (void *)cp->data;
-- 
2.53.0



