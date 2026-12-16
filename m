Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444532;
	b=YglJTLv/3k4cOPseK0xfgBY8UZJ7goMlb0ZTDNwjsSEEuZOyP0igCfLufOrvvb+KRzm5
	 hOagFng3+S/bNFvRc6jQU5ZcYMo8yR2sxiyPWqDgRQscNWo84emlNkN08GcFExRWHyPL3
	 BEjyDOzynlUQOiW0fJpUThOhYV+AlC9d9v2P9BKhCi6S6EDQ8cJCVFb6mglWjflkE8WTH
	 o9VtWQXsonXa1Q5kHHeVevaEm4T29Lq7kZCwDVyiIOttSkW0NOB/x/3zlkSeJb91A6r76
	 33Z4nGOaqMaFwH3i5uHjrOydD4W4EnibrC8o0vot2lOMZ/brGksvXBS+NhJ+Onw4XFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7i6rR00xi0GW/WKdVNtVwftC51oA+GYahDWv6Y6hHB4=;
	b=UJY1Y33WOYcuQlJ2h7pHWtdG42PYMJFdAXsNJAzk0y0Cdj2pf7Z9rux7tgQVuFevPxXz
	 ZKpG34sm78oOJGlS5WQPUfSoG4U8JsDQADXZD8sOLfBx9JkJYql3TOrv7pzEFZt5hYT8o
	 c5qZBvbblDtdoFUylWmpZo/EroSkmAYvZ3qSsFLgaUmPBQSZq80C+NL/zvyrpOF5w/kwp
	 j3CxMOVR/TGvoVJLC+C+Om7ieEtaX4apDfRlGK+Jv3kRwvC0RiqT8yEGqdyc03562xTlP
	 a19XbbW4y7kArOVOAwR85M5/sjllwDQyWC75P8WaXgSVc+WEBWrkEnBOLACh/2zkdJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ey3IYGvA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 999FD606A680;
	Wed, 16 Dec 2026 18:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ey3IYGvA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFEED1F00936;
	Wed, 16 Dec 2026 18:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444532;
	bh=7i6rR00xi0GW/WKdVNtVwftC51oA+GYahDWv6Y6hHB4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ey3IYGvAI+xmZZfFpbg7SR/vEesTXXlcmckDt1+0nPj+5TbT8pdkLpXyQzGPFR7TV
	 eJffjw86cxbXDyGcJpmrZxV6QheGPaZqLvP/yRGtzZiHnamFDP92OkE0uoTm8YlSVa
	 jwQ+T/vUIDehQLR0REgKbbZZh1LzExFNzAOyTXO4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 142/540] tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
Date: Wed, 16 Dec 2026 15:46:39 +0100
Message-ID: <20261216145250.123720414@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Vincent Donnefort <vdonnefort@google.com>

[ Upstream commit a7d4471f85bf2a01dc6f1c21c6eef79014b7c75d ]

TRACE_MAKE_SYSTEM_STR() defines TRACE_SYSTEM_STRING[] whenever
<trace/define_trace.h> includes <trace/trace_events.h>, but only
DECLARE_EVENT_CLASS(), TRACE_DEFINE_ENUM(), and TRACE_DEFINE_SIZEOF()
reference it. Headers with only DECLARE_TRACE() leave it unreferenced
and trigger "defined but not used". Mark TRACE_SYSTEM_STRING[]
__maybe_unused.

Link: https://patch.msgid.link/20261210180542.276431-3-vdonnefort@google.com
Fixes: acd388fd3af3 ("tracing: Give system name a pointer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209140231.8CZpEHiw-lkp@intel.com/
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/trace/stages/init.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/trace/stages/init.h b/include/trace/stages/init.h
index 000bcfc8dd2e7..13176d7c19544 100644
--- a/include/trace/stages/init.h
+++ b/include/trace/stages/init.h
@@ -4,8 +4,8 @@
 
 #define TRACE_SYSTEM_STRING __app(TRACE_SYSTEM_VAR,__trace_system_name)
 
-#define TRACE_MAKE_SYSTEM_STR()				\
-	static const char TRACE_SYSTEM_STRING[] =	\
+#define TRACE_MAKE_SYSTEM_STR()					\
+	static const char __maybe_unused TRACE_SYSTEM_STRING[] = \
 		__stringify(TRACE_SYSTEM)
 
 TRACE_MAKE_SYSTEM_STR();
-- 
2.53.0



