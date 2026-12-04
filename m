Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385705;
	b=D4nKGHH+YridTRavlx8gWe4ueJ/Ongg9R4U7oHLXD8HYLUyNNwCZHZCVQPxe+lLyKS8G
	 84gwfB5NKHnYsoCze3ghi6q8euBi4ttqDTcVcXm0PzzK6GcVJgB4x37N+GRXLgWaKNOUY
	 wxr4niRoZNffrqna/L55rGmpefsvViCwEYWV4P38j/lit9+94Vqo+WFf+4bPnPdqKhR1b
	 fp7LFsdbPDzbpDSfB7yKSGnjqLwq2KrY8GhD/terELhNLxfHjSFqeGOPkNNTTuAmeel9s
	 47keacLoR+KGSiz38jM0R/vnhe/g+tgc4Slz4k9Q/9MbMAC4N3PCZ8/3yORt5KjeqbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P5hpBUXjjer06WwCVnqePXFZn3E43sjbGyEcOlFWNKM=;
	b=FxkgsKZSGWO3iOW39ekZ4/2LG6GxOvVVDVTOLkvouwXpp7jxm8/cRragG9AjW8kPZZfo
	 0LwwhMsRd8lp9r8htSdVYrgt9wxSFGmvPbm/kDmLnUvQK37ilQ4UuMiiDB8QqvgezVP6p
	 ODVQVP7NAyEKi8imZ+17kIeTt9mX9gdIX3AAhyVnQ2/V+u6rX6pyRw/wlTDkmoWA3vhZn
	 D+aGwgDnHmjkwVWYzBuar3nAYw883HG+/2uaWq5D5+mnjk+a06dUe9555pC7AT1eJ8Ao3
	 xMDW+qIl9eB321BnO7yS1Y9FSBZ+2ROoFK5oR/ZwY6NpV2f97KzYdHWAdN21WcGHUIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=frRyYmzg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDF3606A322;
	Fri,  4 Dec 2026 12:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=frRyYmzg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50DB91F000CE;
	Fri,  4 Dec 2026 12:01:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385705;
	bh=P5hpBUXjjer06WwCVnqePXFZn3E43sjbGyEcOlFWNKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=frRyYmzgAXSq4NuLGUA9vu6/WONVE3thtO24zM7qtYnH2wtNWN+jcCGx4X0F31tuZ
	 YjAbj9sK8u1EBXWmQF0MzH5or7J/Szt67rKnjEBm2de/2qb8PN5zSmeDfyhFXYpppR
	 6XTmWTemPa50NCLk2FkbEemaKkTWH743NToweeQU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Bryan Tan <bryan-bt.tan@broadcom.com>,
	Vishnu Dasa <vishnu.dasa@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.6 0633/1167] misc: vmw_vmci: wait for callbacks in event unsubscribe
Date: Fri,  4 Dec 2026 19:01:00 +0900
Message-ID: <20261204100718.545509703@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 824a27d391cf934d3232e8e2dabee221fc4e18ae upstream.

event_deliver() calls the callbacks of the subscribers inside an RCU read
side critical section. vmci_event_unsubscribe() used to call
synchronize_rcu() before it freed the subscription. This did more than
to protect the struct vmci_subscription: when the function returned, no
callback was running any more, and its callers rely on that.

vmci_transport_free_resources() unsubscribes from
VMCI_EVENT_QP_PEER_DETACH and frees the struct vmci_transport, which is
the callback data, a few lines later:

  CPU0                                CPU1
  event_deliver()
    rcu_read_lock()
    vmci_transport_peer_detach_cb()
                                      vmci_event_unsubscribe()
                                        list_del_rcu(&s->node)
                                        kvfree_rcu_mightsleep(s)
                                      kfree(transport)
      spin_lock_bh(&trans->lock)

The event is sent when the peer of the queue pair detaches, so the other
end of a vsock connection chooses the time. vmci_transport_exit() and
vmci_guest_remove_device() unsubscribe callbacks which are gone with
their module.

kvfree_rcu_mightsleep() only waits for a grace period if it cannot
allocate memory. Bring the synchronize_rcu() back. The cleanup work of
the vmci transport now waits for one grace period per socket again.

Fixes: 6da3f33770e0 ("misc: vmw_vmci: Switch to kvfree_rcu() API")
Cc: stable <stable@kernel.org>
Cc: Bryan Tan <bryan-bt.tan@broadcom.com>
Cc: Vishnu Dasa <vishnu.dasa@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/2026102715-escapable-quaintly-8530@gregkh
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/misc/vmw_vmci/vmci_event.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/misc/vmw_vmci/vmci_event.c
+++ b/drivers/misc/vmw_vmci/vmci_event.c
@@ -213,7 +213,12 @@ int vmci_event_unsubscribe(u32 sub_id)
 	if (!s)
 		return VMCI_ERROR_NOT_FOUND;
 
-	kvfree_rcu_mightsleep(s);
+	/*
+	 * Wait for event_deliver(): the caller is going to free what the
+	 * callback works on.
+	 */
+	synchronize_rcu();
+	kfree(s);
 
 	return VMCI_SUCCESS;
 }


