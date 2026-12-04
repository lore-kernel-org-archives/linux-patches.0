Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385046;
	b=v2MeA9B1OS5b1e6cz3pRKv4yAIXsKJcy8ZEXUx0r0KI8HwY9FUWSIFXT7GS9yBvzLj7S
	 uyjEk7bi+ro7DsM3Erln7pr6CIB65U6f3loqxw/vGweKihIsEhkTsHGCUZmG46gfpyyyM
	 LaFr/fSQAot0A2f/gmKYN/73ady/MYtQoft6wdyoEkYl4EEqvU2ISmlxOhXKg3S7RsuBz
	 f6Baa+ArfUIZ7nRy5QkPsCHKUmPJZPbZoiaweWn7pK49vVG1Lr5HpJjS+l0791D1+xwIb
	 sKxHNFMc/SJutCvchRVwyuq7Djr2I78uGfbd9pOnrMNZ2XXyEJS2D3FEcjF64JDheQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zBwQKbStLxuq6JxwgfVXXuhQumHeL6N4ixPg21zVrmM=;
	b=u7V1+H5sgF8okuX76GiJD+zgVzVdZRtCMtD/6Blqdd/B6oqakyQ7oQfX584DzUFV95e5
	 4zv3O27psG8JAy/vN4rfKLG5mz5f/5x2zpTAUv/GmdzaxUR5pRyGpejQVtj2Mw2ihr3td
	 TH2zJNYrtYMhvnDpf4sTFjDF0/dYIlRSfMe7WvPgoJGV+LmbBdTF9H6Luvn3FPx3FNajE
	 soaxhE6jpdw877zVSbq6zsVGgioot3RxUwN/ccHOX2G9FopDvC/O6jnxPLHrMaBlhwHDq
	 k/yiYrS/FGGsFa7yxeG8N3FihDjYghaG/PyCNkb2h1Dw4SEpFCUlNbGrm4YFot+GnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MRFq9AvA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E118D606A322;
	Fri,  4 Dec 2026 11:50:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MRFq9AvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AF2B1F000C2;
	Fri,  4 Dec 2026 11:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385045;
	bh=zBwQKbStLxuq6JxwgfVXXuhQumHeL6N4ixPg21zVrmM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MRFq9AvAl2MYsmiZjoqfhEGDqpKaqayoNeFR3EyTHFRcLYdu+jJdDn0kuEgHeVgcs
	 nKobD626U37JLepr0f5wLZ1ZbKqrw1Lm67hed49mu9ltzbLnUNVIzBXt8tgWwKxouM
	 lciAZtbWg3aJ2C/mZbe7W2P0F3sGpFnuPWlVk9Lk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0396/1167] mailbox: arm_mhu_db: Remove redundant mbox_controller_unregister() on probe failure
Date: Fri,  4 Dec 2026 18:57:03 +0900
Message-ID: <20261204100712.341659422@linuxfoundation.org>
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

From: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>

[ Upstream commit 8228ed61b6cbd6e79531c9ebfcad233c35eae562 ]

mhu_db_probe() registers the mailbox controller via
devm_mbox_controller_register(), which automatically calls
mbox_controller_unregister() through devres when the device is removed
or probe fails. If devm_request_threaded_irq() subsequently fails in
the channel setup loop, the error path also manually calls
mbox_controller_unregister(), resulting in a double call that corrupts
the global mailbox controller list and causes a kernel panic.

Remove the redundant manual call and rely on devres for cleanup.

Fixes: 7002ca237b21 ("mailbox: arm_mhu: Add ARM MHU doorbell driver")
Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Jassi Brar <jassisinghbrar@gmail.com>
[ sashal: Dropped only the mbox_controller_unregister() line, keeping the braces and the dev_err() that upstream no longer has in that branch, since the older dev_err cleanup isn't in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/mailbox/arm_mhu_db.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/mailbox/arm_mhu_db.c b/drivers/mailbox/arm_mhu_db.c
index 27a510d469082..b6eeef867cbfc 100644
--- a/drivers/mailbox/arm_mhu_db.c
+++ b/drivers/mailbox/arm_mhu_db.c
@@ -319,7 +319,6 @@ static int mhu_db_probe(struct amba_device *adev, const struct amba_id *id)
 						IRQF_ONESHOT, "mhu_db_link", mhu);
 		if (err) {
 			dev_err(dev, "Can't claim IRQ %d\n", irq);
-			mbox_controller_unregister(&mhu->mbox);
 			return err;
 		}
 	}
-- 
2.53.0



