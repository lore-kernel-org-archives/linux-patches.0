Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439615;
	b=Dn/9N6nD/eBhfej0XB0lIvRkzJj8hJCEkOt5IeJ/zYz4kBuRH8fEvV3zrJmwzHTFPgc5
	 q2uAQj+FRbdj/nqwmlzFDkdXnaeto2QH2qvwZG2hBHjaSZL58mmLuvC95Cg5flYnnvc8e
	 dC2ufLdFmRWm8ISeJ93cqPx1/eNrYcqEgdOy4LTCNQHF974rcTSd1gEWeoHWHQEqfyh9x
	 5m0wLxR7Ekebl9zbBFqJUubD8T7cTOLmXW26qK6tPmRIiPEtLdKOtSL66bN6rDWg2Oy35
	 Z44mM20+9Kpp9Cx6PENczBaoncJsnOU2Ta9QXDfZ6umgdaX3WRMbp2JyDfd+nQEyywQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iXaQUDp+PEhhB6DsL4nrRUAupCqr1POgPNgQuohx7RQ=;
	b=P13crcc44PaWhorrfC+61kYL/98Sn+WSOZauRjgMVW+FVNGPeZa2ns1foADSHHWsJnm8
	 GHG+Zn0JW7DU5oRzzfDeVezAhiANTDLcGVMYTIsPckDM4e1rETVjWvUvh3KAzHi4Su5XB
	 JyePlV5riqcM7nqp03AvTBAGZ+QajMGjfvjuAUyGK0KOkF3sUK7EhV40kFtbjy9rueh56
	 QJkgspgDlE8IAnHR31609GOAXPx2ivdh+WNJshn4plaUYEjeAVtY7Jo3OUQDVkzJM6CWb
	 uKaTtgklltGHTUXfRiqhCl3egtZMDDr7Wv3TtUEg4gcfWRjsj+etbjIRBpOZcRp9izQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=boqUqGXD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96634606A31D;
	Wed, 16 Dec 2026 16:46:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=boqUqGXD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E71981F00936;
	Wed, 16 Dec 2026 16:46:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439615;
	bh=iXaQUDp+PEhhB6DsL4nrRUAupCqr1POgPNgQuohx7RQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=boqUqGXDoog5QD06iWcBQGr8XKwkyzBkcAuh9HgbA5s0y0m31UF74XeDR+WWfz24u
	 RFUbUFfecBc2tZ6vzSipJWUXcm7kEOD1N3GUHxCtz7sKNWDwuPpId0XVCu/z382zj+
	 me9llhIarCqH6NAF1rcsmZ/ewfCSZ0CxmP4kqvFo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Ryhl <aliceryhl@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 722/986] rust_binder: use u64 for node and handle reference counts
Date: Wed, 16 Dec 2026 15:49:41 +0100
Message-ID: <20261216145346.216431414@linuxfoundation.org>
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

From: Alice Ryhl <aliceryhl@google.com>

commit 89f33682b2c34b12b3a7a549ba94a808f0c7c98d upstream.

On 32-bit platforms, node and handle reference counts currently use
usize, so an unprivileged process can overflow them using repeated
BC_ACQUIRE or BC_INCREFS commands. This triggers an overflow panic when
overflow checks are enabled, or wraps around and corrupts reference
counts when they are disabled. Thus, use u64 for node and handle
reference counts to prevent overflow, and saturate the UAPI counts
reported via BinderNodeInfoForRef at u32::MAX.

Cc: stable@vger.kernel.org
Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Link: https://patch.msgid.link/20261126-binder-32bit-fixes-v1-5-22fc21baf6f8@google.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[aliceryhl: resolve minor conflict in node.rs due to `as _` vs `as u32`]
Signed-off-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/android/binder/node.rs    | 22 +++++++++++-----------
 drivers/android/binder/process.rs |  4 ++--
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/android/binder/node.rs b/drivers/android/binder/node.rs
index 087ec34c2e279..1dfe5cdac3d56 100644
--- a/drivers/android/binder/node.rs
+++ b/drivers/android/binder/node.rs
@@ -133,7 +133,7 @@ fn node_done(&mut self) {
 
 struct CountState {
     /// The reference count.
-    count: usize,
+    count: u64,
     /// Whether the process that owns this node thinks that we hold a refcount on it. (Note that
     /// even if count is greater than one, we only increment it once in the owning process.)
     has_count: bool,
@@ -381,7 +381,7 @@ pub(crate) fn update_refcount_locked(
         self: &DArc<Node>,
         inc: bool,
         strong: bool,
-        count: usize,
+        count: u64,
         owner_inner: &mut ProcessInner,
     ) -> Option<DLArc<Node>> {
         let is_dead = owner_inner.is_dead;
@@ -478,7 +478,7 @@ pub(crate) fn incr_refcount_allow_zero2one_with_wrapper(
         }
     }
 
-    pub(crate) fn update_refcount(self: &DArc<Self>, inc: bool, count: usize, strong: bool) {
+    pub(crate) fn update_refcount(self: &DArc<Self>, inc: bool, count: u64, strong: bool) {
         self.owner
             .inner
             .lock()
@@ -491,8 +491,8 @@ pub(crate) fn populate_counts(
         guard: &Guard<'_, ProcessInner, SpinLockBackend>,
     ) {
         let inner = self.inner.access(guard);
-        out.strong_count = inner.strong.count as _;
-        out.weak_count = inner.weak.count as _;
+        out.strong_count = u32::try_from(inner.strong.count).unwrap_or(u32::MAX);
+        out.weak_count = u32::try_from(inner.weak.count).unwrap_or(u32::MAX);
     }
 
     pub(crate) fn populate_debug_info(
@@ -793,15 +793,15 @@ fn debug_print(&self, m: &SeqFile, prefix: &str, _tprefix: &str) -> Result<()> {
 pub(crate) struct NodeRef {
     pub(crate) node: DArc<Node>,
     /// How many times does this NodeRef hold a refcount on the Node?
-    strong_node_count: usize,
-    weak_node_count: usize,
+    strong_node_count: u64,
+    weak_node_count: u64,
     /// How many times does userspace hold a refcount on this NodeRef?
-    strong_count: usize,
-    weak_count: usize,
+    strong_count: u64,
+    weak_count: u64,
 }
 
 impl NodeRef {
-    pub(crate) fn new(node: DArc<Node>, strong_count: usize, weak_count: usize) -> Self {
+    pub(crate) fn new(node: DArc<Node>, strong_count: u64, weak_count: u64) -> Self {
         Self {
             node,
             strong_node_count: strong_count,
@@ -842,7 +842,7 @@ pub(crate) fn absorb(&mut self, mut other: Self) {
         }
     }
 
-    pub(crate) fn get_count(&self) -> (usize, usize) {
+    pub(crate) fn get_count(&self) -> (u64, u64) {
         (self.strong_count, self.weak_count)
     }
 
diff --git a/drivers/android/binder/process.rs b/drivers/android/binder/process.rs
index 55fbc1426ad46..83bafc9bfe533 100644
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -219,7 +219,7 @@ pub(crate) fn update_node_refcount(
         node: &DArc<Node>,
         inc: bool,
         strong: bool,
-        count: usize,
+        count: u64,
         othread: Option<&Thread>,
     ) {
         let push = node.update_refcount_locked(inc, strong, count, self);
@@ -551,7 +551,7 @@ pub(crate) fn debug_print_stats(&self, m: &SeqFile, ctx: &Context) -> Result<()>
 
         {
             let mut refs = self.node_refs.lock();
-            let (mut count, mut weak, mut strong) = (0, 0, 0);
+            let (mut count, mut weak, mut strong) = (0usize, 0u64, 0u64);
             for r in refs.by_handle.values_mut() {
                 let node_ref = r.node_ref();
                 let (nstrong, nweak) = node_ref.get_count();
-- 
2.53.0



