Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382506;
	b=RJ6hZkWb/8iKDTlWptFZEzvRd37H509viZ5yHQpnqfBE434d3G1Ehc4GwPG6/zcsXG1w
	 darc0N0wb5PfPkfUzJB0CwyRwfOf2zVejEs2QqCIdyzzw18sS6ZikoD6ufCvEW7t8Ct+H
	 NMomyWIY1UxDe1QtlPrm6dGkUqwLlkV1mfgJKAWrhQFHqRqfx/zj4oNM4GViIEs0lPckn
	 WVMF8mcGLUTwqbPBls7Uns41ux+uI37GtN/UiFR8UQgWFikPreYuQn5LDHqHQwUOx7x/i
	 YX9T4eNXB9I35MJ1Fl4jb8IuBPmG6avU3u2QqlxYcXk7K76rndJHBedqOgQUhXUsD0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RUPuNdXHEiTPK+5ZL290ncBY+VK+KbbHjO9lBYSX55k=;
	b=QcY9XfxxpJBU8UtM6T82kNawcC+4zp8th+mWA3ILJDisGpzpWR4jOLerSQQ8fpS5s4YA
	 ZDLrF6tXfZ9SSReVXC7BEhFhaDzoYBjNvRs9boz8smRNeH2bt7DwrFe9WDP0B25eHIDl8
	 2Ml/phRbIV26fbHAwa2mab7pgzVtx6dL2kf62C8PDk1xqcp/wDjBLKBl3PTrs16M5mheY
	 +qjLCNzDQ7PzJpEA9uOG6YzDJMsV7Jy4lZO5byxbyHk/qNJhknSzADMOVbL5NTWocWbQS
	 UVjjn3DpEiMkOkCcIzQR5ezmMpELHYHylfO1QW0X+ytg1kRUxrOZtlS6OyULhZsfS8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="NIyh/b2h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB320606A33C;
	Fri,  4 Dec 2026 11:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NIyh/b2h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E0C1F000C2;
	Fri,  4 Dec 2026 11:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382506;
	bh=RUPuNdXHEiTPK+5ZL290ncBY+VK+KbbHjO9lBYSX55k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NIyh/b2h7CmWeV2eZgOErlDrisJ8h2Q7i82fz/2lNf4d05htoB+dyosiBbbTf1RCS
	 mPEEs75yWM4kAHP2BA8rWngl8C5ZAk1wjku7UsCDkor9nRySKY4McNHFSRXxQ59foX
	 O2P78yPcXC+lfj0nwYZQcRT1oIqP7UrmRRiiHKfE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wang Xiaolei <xiaoleiwangxiaolei@gmail.com>,
	SJ Park <sj@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Brendan Higgins <brendan.higgins@linux.dev>,
	David Gow <davidgow@davidgow.net>,
	Aveline Noir <jm5905938@gmail.com>
Subject: [PATCH 6.18 483/703] mm/damon/tests/sysfs-kunit: fix leaked pid reference in add_targets test
Date: Fri,  4 Dec 2026 19:06:22 +0900
Message-ID: <20261204100640.652129780@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Wang Xiaolei <xiaoleiwangxiaolei@gmail.com>

commit 9d2cc214935ad78b8f54bf886f0b4e3f387fa44f upstream.

damon_sysfs_test_add_targets() creates its monitoring context with
damon_new_ctx(), which leaves ctx->ops zero-initialized.  Since
DAMON_OPS_VADDR is zero, damon_target_has_pid() returns true for the
context, and damon_sysfs_add_targets() therefore calls
damon_set_target_pid() for each target it adds.  That function grabs a
reference to the target's struct pid via find_get_pid().

The test then tears the context down with damon_destroy_ctx(), which
releases such a reference from ctx->ops.cleanup_target().  For the vaddr
operations set that callback is damon_va_cleanup_target(), and it is the
only place where the reference is put.  The test never selects an
operations set, though, so cleanup_target is NULL and both references --
one for each of the two damon_sysfs_add_targets() calls -- are leaked on
every run of the test.  Running the test with CONFIG_DEBUG_KMEMLEAK
enabled reports the leaked struct pid objects as unreferenced.

Fix this by selecting the vaddr operations set for the context before
adding the targets, mirroring what the sysfs interface does.
damon_select_ops() fails if the vaddr operations set is not registered,
in which case the test cannot exercise the pid handling and skips
itself.

Link: https://lore.kernel.org/20261102144627.88843-3-sj@kernel.org
Fixes: b8ee5575f763 ("mm/damon/sysfs-test: add a unit test for damon_sysfs_set_targets()")
Signed-off-by: Wang Xiaolei <xiaoleiwangxiaolei@gmail.com>
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Brendan Higgins <brendan.higgins@linux.dev>
Cc: David Gow <davidgow@davidgow.net>
Cc: Aveline Noir <jm5905938@gmail.com>
Cc: <stable@vger.kernel.org> # 6.7.x
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/damon/tests/sysfs-kunit.h |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/mm/damon/tests/sysfs-kunit.h
+++ b/mm/damon/tests/sysfs-kunit.h
@@ -81,6 +81,15 @@ static void damon_sysfs_test_add_targets
 		kunit_skip(test, "ctx alloc fail");
 	}
 
+	if (damon_select_ops(ctx, DAMON_OPS_VADDR)) {
+		damon_destroy_ctx(ctx);
+		kfree(sysfs_targets->targets_arr);
+		kfree(sysfs_targets);
+		kfree(sysfs_target->regions);
+		kfree(sysfs_target);
+		kunit_skip(test, "vaddr ops not registered");
+	}
+
 	damon_sysfs_add_targets(ctx, sysfs_targets);
 	KUNIT_EXPECT_EQ(test, 1u, nr_damon_targets(ctx));
 


