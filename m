Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388748;
	b=FQwJGA/zqel4+RRnlO1mFb+Lb6gATA0QkHHgFF1dlzt0RWs5Bwf6PrvK/EynzBcjPcPZ
	 dbqwlIu+D+dZGFpAFfrUTP0//afMBki60aRfsRkytEdUeSdhLzvif2IOQFU/NGbE4h7Wd
	 ik1p/nXh/WbTEaoUabSOGJn6x7hA9HyaQIciR8XriZ3eBb1dmQpoJKYNDuWiCdpcOB3Vy
	 sSARac+r53hS9yM/CRE+DETTUVQKfuIYkYNj3ZrEW/pL9RGU3IFmrOvo0EJPo+BtvM+gx
	 Z3yBzl0vIg1LqxCMsHqtg9qxt3b31qEK0PDiV9DBKu4SwMWMERkoTunDXIz7NvjN9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388748;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gt7iNM+lJJ6bnM662HCYWCVIIJ6JcpUSK0pcdG7Hy/M=;
	b=ceJcM9dI/ng7pB6y0Ze61/+eNpX8FJix58V/nJ1UVmxY3YPUXvbTBUVY9/6utmGGmWEm
	 QMAdyWuxv7bNUeH7kjdBTMt5FY/7SBVJK9ua7OUjoNGZP5G9aocBIFkT+ocjI86Lz2nkv
	 zdxHD077Kdw0N6LPA/dTpzpERjsYqDvmEKrxIQsz7f45RtIiVlFEyHuDIlGGjTcdr1lJC
	 vq/wLM9s0Th8gEhS2zHZYNP2KPBuXMqnXK3L1n9jK2y6rmklZR7yw17l86GVV1Zu4cDtf
	 YAkOYxoQFq2Lwpq7GeTqOZr4+89WWV1HWqyiQTE8Q5PlO5Jb8FB3HSGHxy0Z3qtrOsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u5YFVcwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E087A606A32C;
	Fri,  4 Dec 2026 12:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u5YFVcwq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3D1A1F000C2;
	Fri,  4 Dec 2026 12:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388747;
	bh=gt7iNM+lJJ6bnM662HCYWCVIIJ6JcpUSK0pcdG7Hy/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u5YFVcwqAaSd2t6IrZEiWw2Fkgl8KwBZcOLHm0rkXIFYpwvKOrU9xQE0jlU2msZ9R
	 XBIjooH99X/TUDW060e/QGtaI/tUndGKiAdh8pfn+IQqSemoju/A9+rMuSmRmLo4gH
	 rLqyvPMfAg+FwaFpWz5eki3CreDorb2KMVWWcJZY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bryan Tan <bryantan@vmware.com>,
	Vishnu Dasa <vdasa@vmware.com>,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	"Joel Fernandes (Google)" <joel@joelfernandes.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0738/1059] misc: vmw_vmci: Rename kvfree_rcu() to kvfree_rcu_mightsleep()
Date: Fri,  4 Dec 2026 19:04:29 +0900
Message-ID: <20261204100703.095356702@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Uladzislau Rezki (Sony) <urezki@gmail.com>

[ Upstream commit 09b2286af617bc6f9480404b565393628f86037d ]

The kvfree_rcu() macro's single-argument form is deprecated.  Therefore
switch to the new kvfree_rcu_mightsleep() variant. The goal is to
avoid accidental use of the single-argument forms, which can introduce
functionality bugs in atomic contexts and latency bugs in non-atomic
contexts.

Cc: Bryan Tan <bryantan@vmware.com>
Cc: Vishnu Dasa <vdasa@vmware.com>
Reviewed-by: Vishnu Dasa <vdasa@vmware.com>
Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Signed-off-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Joel Fernandes (Google) <joel@joelfernandes.org>
Stable-dep-of: 824a27d391cf ("misc: vmw_vmci: wait for callbacks in event unsubscribe")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/vmw_vmci/vmci_context.c | 2 +-
 drivers/misc/vmw_vmci/vmci_event.c   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/misc/vmw_vmci/vmci_context.c b/drivers/misc/vmw_vmci/vmci_context.c
index 172696abce31b..f22b44827e929 100644
--- a/drivers/misc/vmw_vmci/vmci_context.c
+++ b/drivers/misc/vmw_vmci/vmci_context.c
@@ -687,7 +687,7 @@ int vmci_ctx_remove_notification(u32 context_id, u32 remote_cid)
 	spin_unlock(&context->lock);
 
 	if (notifier)
-		kvfree_rcu(notifier);
+		kvfree_rcu_mightsleep(notifier);
 
 	vmci_ctx_put(context);
 
diff --git a/drivers/misc/vmw_vmci/vmci_event.c b/drivers/misc/vmw_vmci/vmci_event.c
index 5c35874671783..89ab9f05b88c5 100644
--- a/drivers/misc/vmw_vmci/vmci_event.c
+++ b/drivers/misc/vmw_vmci/vmci_event.c
@@ -213,7 +213,7 @@ int vmci_event_unsubscribe(u32 sub_id)
 	if (!s)
 		return VMCI_ERROR_NOT_FOUND;
 
-	kvfree_rcu(s);
+	kvfree_rcu_mightsleep(s);
 
 	return VMCI_SUCCESS;
 }
-- 
2.53.0



