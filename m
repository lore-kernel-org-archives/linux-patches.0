Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438594;
	b=muBilqC/ZgARo5rhZgugnRmTeLMt7gXz8ZM9kxKeggTBVMJrw2GimE+7tVyVZHIJYhvm
	 xIo61FLVjuRIkbXtz7e82dwx2p5wAX7Q4fMiEp2koO/imlcK6wlMvNRWYdD2VBD4uUjJz
	 9L0TBIU+6p5RZOfImxp6S9Wl/jUJJxlKxtnsW1u5lkTCWEyustY81RzdYxL62/AzmnyUi
	 6kFjLASv4ApffI9lJ3yIcqp1uETWNDFaTr1AVoBwM7VN2RSlsU5iNclzBs67dakcddSIp
	 IUBUK7EmHKR5alMJahm0AAn1X1XX60R+xDI5VMVVoC8Dw8yVftT1T2fZweaoOi5hrqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SRTT5ih+VpM+jbjqZne/Wc7ZrM1HzzHpDx9Y1G37Gew=;
	b=OLgBRhU3QmR7uHxxX/nryXNsjniZmgKCo8ADSuv/2MsY7LXods7jo9ZLWYs3xMVVTtGN
	 W0bqYy26lsVJjUd3LyJE+b3tPMYgcQlfF7kOpGrAVUf7CDx/dTp3phKIo+iBR2eMm+3p0
	 k/6yjtpfyorF+oLP+uXoNC0KwZkWamVDeSlEy94Ne6Ozlj1G22kHgoXj+hQCi2MYfxXpt
	 wJEPcboFtD71eFnh0nO8PoyfOJqetUtsXYohiXiZO11rVjietEgAvP70n03Mi5Yza2/So
	 DcH3vBkPfKuB9VlR3qOaBzfmDpzsKT0luF81uanE72T35nblSP7lnbtqxcXfLuY3GZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZrObVHeL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1721606A31D;
	Wed, 16 Dec 2026 16:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZrObVHeL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D4791F00936;
	Wed, 16 Dec 2026 16:29:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438593;
	bh=SRTT5ih+VpM+jbjqZne/Wc7ZrM1HzzHpDx9Y1G37Gew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZrObVHeLvLHMWbXx0P331mtBFL6MLzQu9sK1dmcglEpyhJTtjFhmqY+4hxJPM0wTc
	 77Tzcq46bKmgI1qomOFPn6r3J/DTnh0wjSmiiXLZnG7nwmPDj0fW0UNXQ3jB1Hifm/
	 6Rfcwa94b42d0tDg+iRAw+3+CrzcDyD9T7FAz1t4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Nguyen Le Duy <inguyen@fit.vut.cz>
Subject: [PATCH 6.18 399/986] rust_binder: make work items of a deleted node a no-op
Date: Wed, 16 Dec 2026 15:44:18 +0100
Message-ID: <20261216145338.739132055@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Nguyen Le Duy <inguyen@fit.vut.cz>

commit 5ebc1e7ee2e906e93bba17e74de264f92819e348 upstream.

When a node has no references left, do_work_locked() removes it from
the owner's nodes tree. However, a Node work item may still be queued
at that point. This happens when a strong zero2one increment is
scheduled through a NodeWrapper while the Node is already queued, all
references are dropped again, and the wrapper runs first and deletes
the node.

When the stale work item runs later, do_work_locked() calls
remove_node(self.ptr) again. If userspace has created a new node with
the same ptr in the meantime, this removes the new node from the tree.
The owner can then no longer look it up, so BR_RELEASE and BR_DECREFS
are never sent for it, and the next BINDER_TYPE_BINDER with that ptr
creates yet another node. Since update_node() looks nodes up by ptr,
freeing a buffer that refers to the hidden node decrements the other
one, and a later NodeRef::absorb() hits:

  rust_kernel: panicked at drivers/android/binder/node.rs:822:17:
  assertion `left != right` failed
    left: 0
   right: 0
  kernel BUG at rust/helpers/bug.c:7!
  Call Trace:
   NodeRef::absorb
   Process::insert_or_update_handle
   AllocationView::transfer_binder_object
   Thread::copy_transaction_data
   Transaction::new
   Thread::transaction

No race is needed, and with CONFIG_USER_NS=y an unprivileged user can
trigger this with a binderfs mount in its own user namespace.

Fix this by tracking in NodeInner whether the node has been deleted,
and making Node::do_work() and Node::cancel() only clear the delivery
state of a deleted node. A node is only deleted once it has no
references, so any BR_RELEASE and BR_DECREFS were already sent, and no
new reference can be taken on it. NodeWrapper::do_work() does not need
the check, since the node is never deleted while the wrapper is queued.

The delivery state is cleared by a new DeliveryState::node_done(), which
also replaces the open-coded reset that Node::do_work() already had.

Found with the Kani model checker. Tested with a reproducer on v7.4-rc3
in QEMU, x86_64 only.

Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Cc: stable <stable@kernel.org>
Suggested-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Nguyen Le Duy <inguyen@fit.vut.cz>
Link: https://patch.msgid.link/20261124211809.3692554-1-inguyen@fit.vut.cz
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/android/binder/node.rs |   28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

--- a/drivers/android/binder/node.rs
+++ b/drivers/android/binder/node.rs
@@ -122,6 +122,13 @@ impl DeliveryState {
         self.has_pushed_wrapper = true;
         self.has_strong_zero2one = true;
     }
+
+    /// The `Node` was delivered or dropped, and the wrapper is not scheduled.
+    fn node_done(&mut self) {
+        self.has_pushed_node = false;
+        self.has_weak_zero2one = false;
+        self.has_strong_zero2one = false;
+    }
 }
 
 struct CountState {
@@ -176,6 +183,8 @@ struct NodeInner {
     active_inc_refs: u8,
     /// List of `NodeRefInfo` objects that reference this node.
     refs: List<NodeRefInfo, { NodeRefInfo::LIST_NODE }>,
+    /// Set when `do_work_locked` removes the node from the owner's `nodes` tree.
+    is_deleted: bool,
 }
 
 #[pin_data]
@@ -228,6 +237,7 @@ impl Node {
                     has_oneway_transaction: false,
                     active_inc_refs: 0,
                     refs: List::new(),
+                    is_deleted: false,
                 },
             ),
             debug_id: super::next_debug_id(),
@@ -626,6 +636,7 @@ impl Node {
         }
         if no_active_inc_refs && !weak {
             // Remove the node if there are no references to it.
+            inner.is_deleted = true;
             guard.remove_node(self.ptr);
         }
         drop(guard);
@@ -718,9 +729,13 @@ impl DeliverToRead for Node {
             return Ok(true);
         }
 
-        inner.delivery_state.has_pushed_node = false;
-        inner.delivery_state.has_weak_zero2one = false;
-        inner.delivery_state.has_strong_zero2one = false;
+        inner.delivery_state.node_done();
+
+        if inner.is_deleted {
+            // Nothing is pending for a deleted node, and userspace may already have reused its
+            // address for a new node, so leave the tree alone.
+            return Ok(true);
+        }
 
         self.do_work_locked(writer, owner_inner)
     }
@@ -734,6 +749,13 @@ impl DeliverToRead for Node {
             return;
         }
 
+        let inner = self.inner.access_mut(&mut owner_inner);
+        if inner.is_deleted {
+            // A deleted node has nothing to deliver, so don't requeue it.
+            inner.delivery_state.node_done();
+            return;
+        }
+
         // If BINDER_THREAD_EXIT is invoked on a thread with a pending node refcount update, we
         // should move ourselves to ensure the refcount update is still delivered.
         if let Some(node) = ListArc::try_from_arc_borrow(self.as_arc_borrow()) {


