Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443850;
	b=mu6n9NUYv7FO32LG6j2IkRmVxmV4yFF1gOWRt9oVzjn0CPxVaLRe4JYwKjrcjSI/a3EU
	 +LC1wruiadAmlZEZ+ERmJk1STTbYMTzuYHWtjqV9shhmSnOoIBQ7+CYhzBa9N50LbZsq0
	 5CrxeInY4vmQshg94WoywPUHLzjp2sVaEETirwAxs7zRyROqVDzeVKvpULY/KfWufJsaV
	 vY2xGASZEum4UOFp4hDX3OCrvXp/bGbLjlARRgI2SHANEhh5gZAcUgMQXYIPBXEqFUdNJ
	 Q562/HVBh+mJcTsnaQMD78zuiXka3Emovhmk1cJe97tIu7LO4Xh7LJBetRl56Hb3JJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OJNq6CjjnbbKUaE4Q+8CAcKEfQtkqc6TM5KDPtAPyoQ=;
	b=3JbIcKBgVGvs/UFhPcXQpQg8O0mPGzc1g2Ft+hR93Gn5K9MNAlwSZWlATkHNLzQ3N+Da
	 +z0k1LOaiXCr1O8D7p5BMsWyIVOeyW++olcSxEbjXDY2tbSd2cESoWWvl8R5R2qhG20F+
	 xlRhBeQFZIPpyHDNfscQE8bZmwO2NgYDeIHO3f8jf4vtcwS1P+7CQPB8x2SWm3Z2ebkpM
	 gwwb3/Iz7i5Lemm+dME9RKDkgNrB9m4DIS1ysfeQSUWXelMyFaJF56Fg/15b9O8OXdewp
	 pFD0XEVCCeP1vH0eySRFiJhVRyXJYwsUiDDlhQBv9M7DqIygE3+BqR0YnUgNHh8cUqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J+ouL/4p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3028606A338;
	Wed, 16 Dec 2026 17:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+ouL/4p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1497C1F01567;
	Wed, 16 Dec 2026 17:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443849;
	bh=OJNq6CjjnbbKUaE4Q+8CAcKEfQtkqc6TM5KDPtAPyoQ=;
	h=From:To:Cc:Subject:Date;
	b=J+ouL/4pT19KBW+DWgd3yWdhj7GCtYlAdC67b+zMNMyp9waLlxuB6f243EY9TOUzd
	 2o5BEjRtKGykyBBwYrqF8+6zmS7JyjPPbr44ZbU1C26TsK6Pa1TQwKSWcAVezi2+gJ
	 yaZaOoaDL5xlqfwI2Ie0MCdymJg9Q8B8Nll/44f4DwflJV1DjCYXBo7pKCOjAwYbB8
	 c9ZZ6GEI/rhQ4+13yR8XcrE9Vi+BcCovWgHnAOmYjCFVBOuDmS6VrUzknswKwLB9cO
	 O8CcVrkQSav1xcIah6soNc3rhmgXg78Fk46ZILuy3Ro2F1wLHmq54B0x3vC1a4e06f
	 uNNuMLEXCRAZQ==
From: Miguel Ojeda <ojeda@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: driver-core@lists.linux.dev,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Zhi Wang <zhiw@nvidia.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	patches@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] rust: device: fix `dead_code` expectation for `parent()`
Date: Wed, 16 Dec 2026 18:57:14 +0100
Message-ID: <20261216175714.22857-1-ojeda@kernel.org>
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

When the PWM or the fwctl abstractions are enabled, `parent()` is not
dead code:

    error: this lint expectation is unfulfilled
       --> rust/kernel/device.rs:270:50
        |
    270 |     #[cfg_attr(not(CONFIG_AUXILIARY_BUS), expect(dead_code))]
        |                                                  ^^^^^^^^^
        |
        = note: `-D unfulfilled-lint-expectations` implied by `-D warnings`
        = help: to override `-D warnings` add `#[allow(unfulfilled_lint_expectations)]`

Thus add them to the condition.

Cc: stable@vger.kernel.org
Fixes: d8046cd50879 ("rust: pwm: Add complete abstraction layer")
Fixes: e052daab94ee ("rust: introduce abstractions for fwctl")
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
---
The alternative is a plain `allow`, but I think Danilo wanted to catch
new users of this.

 rust/kernel/device.rs | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/rust/kernel/device.rs b/rust/kernel/device.rs
index 2291d85b6849..caf57a9ab63c 100644
--- a/rust/kernel/device.rs
+++ b/rust/kernel/device.rs
@@ -267,7 +267,14 @@ pub(crate) fn as_raw(&self) -> *mut bindings::device {
     }

     /// Returns a reference to the parent device, if any.
-    #[cfg_attr(not(CONFIG_AUXILIARY_BUS), expect(dead_code))]
+    #[cfg_attr(
+        not(any(
+            CONFIG_AUXILIARY_BUS,
+            CONFIG_RUST_FWCTL_ABSTRACTIONS,
+            CONFIG_RUST_PWM_ABSTRACTIONS
+        )),
+        expect(dead_code)
+    )]
     pub(crate) fn parent(&self) -> Option<&Device> {
         // SAFETY:
         // - By the type invariant `self.as_raw()` is always valid.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
--
2.56.1
