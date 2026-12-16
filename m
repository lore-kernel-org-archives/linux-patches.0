Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434771;
	b=U5p3hkzVD8S0mS1RQ0PzOvss5Jwq1WMXtrTDOjrPWmzB3p+QPd3oil5r5/br6hTew/di
	 OXg5Vi606tQGbZHL8TgFZFeWk2eGEr0Povlvh3RbQfleh1vdCOEBGl/M/ceQA7LOvyM4C
	 QJGhRBDE8ZInW1eczVp+3boyMG0UYkrTaDzGYBTL43dmNZ1gMJ4lTcLA43Q+t35IwaSHX
	 Eu98nRg04z3M1z+h96NYtmzXYr61aihcjJpccrOMCjSkX79JQFSG4Qh85Yxlx9+yryaD5
	 vY4eKu3sO+T0P/MJhwdgxBq535Cyokn7fetkT8mf5wHCUxl1zJx7D1y1Oo2y39xOQEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434771;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rGJiiODgQoS8+JftI3ingih0Un5STDQ/YK72cN+1IoM=;
	b=me277S1zgnc65IrcfwB/oRwlxy4wIrdC/OnOz1RS4FRersyEnDBaQpIzyaMxcfBCoqnw
	 XrkeRvXXz7x5aOcCP2OlACDBpsomRm3Bo07EjYvotyjhRV3VcbtxfS1xX5n0vUWRDMxys
	 x42uneXSn6fURPfPjgwyXBLQZrqZY1TYw8hxcaHuGj0i4I6TPbUhdFigKG8tO7QKAa4Ng
	 LNEzQLO3Dj531HF+b+UHOPmGMcYvJfUSu85IPd99agNiLpKFjrxwZItl4b+jkn4JC8ic2
	 ZFXcpOkTccgtnMByQyoXvb+WL9btnk4dwRuNr/XjgOpfuI6foQUAwQU5u0NlEBrVyKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bd+04oa3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA77606A31D;
	Wed, 16 Dec 2026 15:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bd+04oa3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3001F1F00936;
	Wed, 16 Dec 2026 15:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434771;
	bh=rGJiiODgQoS8+JftI3ingih0Un5STDQ/YK72cN+1IoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bd+04oa3W8G95o6+895S/s76mymxvLgzwzO+n4YHQci/m4XUHi6aXTDFOqycG35Jn
	 97hMlBxyrxDjJpg5w9V1tFU60Ko8m4OyWgvW4ko3rnRzIXX4Mkam6m5QbrGVuZJ0zt
	 VEeF1rphxM/XjcGkfrCv1eT+ZOZjeXgn0nGL6AjU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Ryhl <aliceryhl@google.com>
Subject: [PATCH 7.3 0464/1124] rust_binder: use u64 for node and handle reference counts
Date: Wed, 16 Dec 2026 15:43:25 +0100
Message-ID: <20261216145354.084690054@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/android/binder/node.rs    |   22 +++++++++++-----------
 drivers/android/binder/process.rs |    4 ++--
 2 files changed, 13 insertions(+), 13 deletions(-)

--- a/drivers/android/binder/node.rs
+++ b/drivers/android/binder/node.rs
@@ -135,7 +135,7 @@ impl DeliveryState {
 
 struct CountState {
     /// The reference count.
-    count: usize,
+    count: u64,
     /// Whether the process that owns this node thinks that we hold a refcount on it. (Note that
     /// even if count is greater than one, we only increment it once in the owning process.)
     has_count: bool,
@@ -395,7 +395,7 @@ impl Node {
         self: &DArc<Node>,
         inc: bool,
         strong: bool,
-        count: usize,
+        count: u64,
         owner_inner: &mut ProcessInner,
     ) -> Option<DLArc<Node>> {
         let is_dead = owner_inner.is_dead;
@@ -492,7 +492,7 @@ impl Node {
         }
     }
 
-    pub(crate) fn update_refcount(self: &DArc<Self>, inc: bool, count: usize, strong: bool) {
+    pub(crate) fn update_refcount(self: &DArc<Self>, inc: bool, count: u64, strong: bool) {
         self.owner
             .inner
             .lock()
@@ -505,8 +505,8 @@ impl Node {
         guard: &Guard<'_, ProcessInner, SpinLockBackend>,
     ) {
         let inner = self.inner.access(guard);
-        out.strong_count = inner.strong.count as u32;
-        out.weak_count = inner.weak.count as u32;
+        out.strong_count = u32::try_from(inner.strong.count).unwrap_or(u32::MAX);
+        out.weak_count = u32::try_from(inner.weak.count).unwrap_or(u32::MAX);
     }
 
     pub(crate) fn populate_debug_info(
@@ -806,15 +806,15 @@ impl DeliverToRead for Node {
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
@@ -855,7 +855,7 @@ impl NodeRef {
         }
     }
 
-    pub(crate) fn get_count(&self) -> (usize, usize) {
+    pub(crate) fn get_count(&self) -> (u64, u64) {
         (self.strong_count, self.weak_count)
     }
 
--- a/drivers/android/binder/process.rs
+++ b/drivers/android/binder/process.rs
@@ -231,7 +231,7 @@ impl ProcessInner {
         node: &DArc<Node>,
         inc: bool,
         strong: bool,
-        count: usize,
+        count: u64,
         othread: Option<&Thread>,
     ) {
         let push = node.update_refcount_locked(inc, strong, count, self);
@@ -579,7 +579,7 @@ impl Process {
 
         {
             let mut refs = self.node_refs.lock();
-            let (mut count, mut weak, mut strong) = (0, 0, 0);
+            let (mut count, mut weak, mut strong) = (0usize, 0u64, 0u64);
             for r in refs.by_handle.values_mut() {
                 let node_ref = r.node_ref();
                 let (nstrong, nweak) = node_ref.get_count();


