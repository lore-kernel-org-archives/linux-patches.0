Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693201;
	b=ZMDzP6K9xDqE9p4ay3LbJ5Mep9tRO3e5LmuX0Dymbph7Sy82Hh/re3YALl232U4XCsEQ
	 rjtG4eq3nLNXTQ4zeUAb6AI/w02GP4Mi464CbRnhTPDEJIKKs9Kwhbv+SexFrxyiB/RP3
	 hpXTfnkIDixrq8EOkVzQHv4VUitl6ZZ3PKqmAwHJ3yubrkPVBHqI2MIUop31uQmLB3bv9
	 63isYylZFwegeV8Xx7HTmk/imkYP/zNrgP5WAPleD4Nek7ifjO+cYo2j5Yga8/nNNk0ma
	 Lm15QQBgCTKcl05C2gx0OS2DQh8th9io2yHSUyhU1IlKjleagatOvDsPRFZ+fKhUVcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IB0sK4XOFWjWmvdGkPNvp+8R7Em2Vv+p0kJyENrW2fk=;
	b=nSZW63upuTU3r/GUWOlo+nrFIBSbIG6CcvcMIy/ayvW3mv9RruH8PNW3y5ZQ6q/H7OwO
	 sTPI2sdgfZa4ImdRTUf0jMoTWOuHwd2t04wNIqe9Zu77jkSLBpO2PQg9MZGapdi7Bm4sZ
	 w7qK9UgJeXGumoQAyznSgoGvtt192ZYjhUBozPmgxo4FZ60TX+DKwLf6j8UfKgnq3UQRD
	 hZNz/gvrxvZFFlBk06xrVw/uH6Y2l4kUHSdjD1p5YP1kYM0BAoFkcA2x565SSvFDRjNY8
	 lntWQFaegsBI6EjjQDGpbyHVZzv5HDtCwOiRGLWwXWAVkr5ScKY2Whq66zaOqknBdhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv3eFDo8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5CF606A31F;
	Thu, 31 Dec 2026 05:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dv3eFDo8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8AD1F000DB;
	Thu, 31 Dec 2026 04:59:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693201;
	bh=IB0sK4XOFWjWmvdGkPNvp+8R7Em2Vv+p0kJyENrW2fk=;
	h=From:To:Cc:Subject:Date;
	b=dv3eFDo85b4T4yaXCWMbejcY0hObjPnaTnpfKdUe56Z0/w540MwxjlFeljltlri3V
	 nwv/EZp096UtZ2pucZDGR93azv4l/lpgoA7GCuo1TP5LF9QeZWzWKXsClR5e5IBgJO
	 bqVX73La21q9csjNn8MF7pi8FzWNliFfBM20tc/W7xJY6YXYLCFl36PCXi6DJw+41Y
	 /ZBFFzFog2BNFo3bHtNpXNBetNCLB8zQE2m+s4r5uGV8y2gkE1lgFEsnpPmzFtOc2w
	 nZE6INj/dxp0ls7gPOAlKqt6/monX6ZfPqgFFJh2lxv3S4Fr9qX6PCiEJkC3S3wp0E
	 hTmqzpQwnW5HA==
From: Miguel Ojeda <ojeda@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	patches@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] objtool/rust: match the generic `unwrap_failed` of Rust 1.101.0
Date: Thu, 31 Dec 2026 05:59:49 +0100
Message-ID: <20261231045949.48552-1-ojeda@kernel.org>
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

Starting with Rust 1.101.0 (released 2026-12-24), under
`CONFIG_CC_OPTIMIZE_FOR_SIZE=y`, `objtool` may report:

    lib/find_bit_benchmark_rust.o: warning: objtool: _R..._6kernel6module6Module4init()
    falls through to next function _R..._13InPlaceModule4initBy_()

due to calls to the `noreturn` symbol:

    core::result::unwrap_failed::<kernel::alloc::AllocError>

because Rust made `unwrap_failed` generic [1]. It doesn't fail when
optimizing for performance because each crate gets its own copy of
the function.

Thus look for the name anywhere in the symbol instead, like we already
do for `assert_failed`, which is generic too.

This covers `unwrap_failed_inner` as well, so remove its entry.

See commit 56d680dd23c3 ("objtool/rust: list `noreturn` Rust functions")
for more details.

Cc: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: stable@vger.kernel.org # 6.12.x (Rust is pinned in older LTSs)
Link: https://github.com/rust-lang/rust/pull/164059 [1]
Signed-off-by: Miguel Ojeda <ojeda@kernel.org>
---
 tools/objtool/check.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/tools/objtool/check.c b/tools/objtool/check.c
index 4ef5bf97d333..78e714fe5bb7 100644
--- a/tools/objtool/check.c
+++ b/tools/objtool/check.c
@@ -200,8 +200,6 @@ static bool is_rust_noreturn(const struct symbol *func)
 	       str_ends_with(func->name, "_4core5sliceSp15copy_from_slice17len_mismatch_fail")		||
 	       str_ends_with(func->name, "_4core6option13expect_failed")				||
 	       str_ends_with(func->name, "_4core6option13unwrap_failed")				||
-	       str_ends_with(func->name, "_4core6result13unwrap_failed")				||
-	       str_ends_with(func->name, "_4core6result13unwrap_failed19unwrap_failed_inner")		||
 	       str_ends_with(func->name, "_4core9panicking5panic")					||
 	       str_ends_with(func->name, "_4core9panicking9panic_fmt")					||
 	       str_ends_with(func->name, "_4core9panicking14panic_explicit")				||
@@ -217,6 +215,7 @@ static bool is_rust_noreturn(const struct symbol *func)
 	       str_ends_with(func->name, "_4core9panicking32panic_null_reference_constructed")		||
 	       str_ends_with(func->name, "_4core9panicking36panic_misaligned_pointer_dereference")	||
 	       str_ends_with(func->name, "_7___rustc17rust_begin_unwind")				||
+	       strstr(func->name, "_4core6result13unwrap_failed")					||
 	       strstr(func->name, "_4core9panicking13assert_failed")					||
 	       strstr(func->name, "_4core9panicking11panic_const24panic_const_")			||
 	       (strstr(func->name, "_4core5slice5index") &&

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.98.0

