Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913180;
	b=5I1jGfhHWu3UXkwXi92blQjkGNciYgft9CXGbwjcrHsfV5Bt6SZI9VkDRr+kFdQiWhbe
	 MWGIXVxr/8uTww2hlSxeroIwwb9wp709LQDx6fhsJpCEzeeVfPOj6oSIo9WUfA4fyi6+y
	 Y2/LUDg5KRfZ2I1I73icCtnxUkXBoWY9gf/lzU1ZKcJFPELabKUJiLcXM1TCFmM1WLWpo
	 q2eIGkYAWc6Bovf6zQNBLVwqISQI3iJGj+zxMIoeco4V4DSBg8BFuqxq0yMurMyGWzZG1
	 llC7dd+hkqt0vJUXtqDjTYrMhOygvtwKNMWcRYpdkgHPK1N7RwXbPNGEbPytAfzm5YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913180;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hXpldh+XmOEm84gAN4dz0Y/XEeGsXvsU2obGJ5ukCgM=;
	b=qU01+t0Dh7lpj/VA6B4DjsIVS7phpLogPwL/ko0GwDEtU7dO2t32czKvjB1GNy0E32XK
	 l/5mXSTKHdPehQZYZ6JPQFZEIdcBXziEbQkDrOxZGaytN/f1rvplZTMgXiBWboMEGB6ZS
	 2ofvfjQKog3wmgS7K69jAiBixpGkVatUVIzWZcpVzbFid9dswbKu/PHFIhfNXZ9BO0kCI
	 xi09tsFWRDP3W1fGgWVsjAz0wHass7Oq0jgX/o9ESz4GQil4hXPsel9wD25Wyo/4YjYwI
	 cjH1U/gyHuyQUDs8KBE65NJj5y6LVogClEACjk0ckPs5+2xCJAgGvAfg8bFOSnKC3Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BPkb1GeD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD382606A31A;
	Thu, 10 Dec 2026 14:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BPkb1GeD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3714D1F00A06;
	Thu, 10 Dec 2026 14:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913180;
	bh=hXpldh+XmOEm84gAN4dz0Y/XEeGsXvsU2obGJ5ukCgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BPkb1GeD80x+G5EXnotBIyvClaB6Vc2lvBtjftj544ovDiFi8kNQAhSbbTiOGeC0i
	 E19NTk7K9M1MVtuoyanlzWmWES3VvV0NKa42Cij0wJ+3qQ14fTuwPhoqbW9JaFBFGO
	 3cmVbomUhgimN4vBr24FIfweRx9Fx/YrLgzD1qOs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	Ming Lei <tom.leiming@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 6.18 421/588] selftests/ublk: use the configured kernel UAPI headers
Date: Thu, 10 Dec 2026 14:38:13 +0100
Message-ID: <20261210134042.657950533@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

[ Upstream commit d9667b1a6a3387ef934667b9a2e6c099eee0e4f1 ]

With generated headers in an output directory, the hardcoded source-tree
include path falls through to distribution headers. New ublk flags and
structure members, including UBLK_F_IO_DESC_SIZE, are then missing.

Use KHDR_INCLUDES to consume the headers from the kernel under test, and
add the headers target as an order-only prerequisite of the ublk
programs, as nolibc-test does, so that a standalone build installs them
first. Baseline builds fail on the missing definitions; GCC 14 and Clang
21 builds succeed with the output-directory headers and target liburing
development files available.

Fixes: e371b9d3368c ("selftests: ublk: kublk: fix include path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20261126231706.1303486-1-sashal@kernel.org
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[ sashal: Replaced -I $(top_srcdir)/usr/include with $(KHDR_INCLUDES) and added the headers order-only rule after the kublk rule, since the surrounding context lines were missing. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/ublk/Makefile | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ublk/Makefile b/tools/testing/selftests/ublk/Makefile
index d441483eb1e78..0e172c19a0d84 100644
--- a/tools/testing/selftests/ublk/Makefile
+++ b/tools/testing/selftests/ublk/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 
-CFLAGS += -O3 -Wl,-no-as-needed -Wall -I $(top_srcdir)/usr/include
+CFLAGS += -O3 -Wl,-no-as-needed -Wall $(KHDR_INCLUDES)
 ifneq ($(WERROR),0)
 	CFLAGS += -Werror
 endif
@@ -51,6 +51,7 @@ LOCAL_HDRS += $(wildcard *.h)
 include ../lib.mk
 
 $(OUTPUT)/kublk: $(filter-out $(STANDALONE_UTILS),$(wildcard *.c))
+$(TEST_GEN_PROGS_EXTENDED): | headers
 
 check:
 	shellcheck -x -f gcc *.sh
-- 
2.53.0



