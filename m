Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437978;
	b=qCB5pwk63gtlCOghlbDHxfAtWE8T2mp8udNEk4wU3bu+bi7SmrUqjClYpd58iOTQfn0c
	 2VnQAuqPRvef4GEMYJUG8lpkXag13FCJuWJQuLW5hegs92WS9QJhk2xZ3FEXoux2EyWs8
	 0swyv35Pv0bzaUCt0s980IABDufA398raOdpLyH8fY39EkSVZciCPUU1umq7n8g5NIDKT
	 SvgzdKvf6wUE0BYDHLfWom0zMaCyU6uTAwuPAH2SYLrfKnVzuE1o0hE2litmUoPhVxfuq
	 5NcW1WezpbZFxaL5EnTqZSv9ODe4ConlD7ec62RWg2jhT/PyE4+RgsQIhnFBAY1Nt+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QK9QXcdpTSQKaKzH2GIGLyvuyQYbXCSdcuiW4OubuW4=;
	b=HB30JqlDN6RIKdgNjagroYzXn7RO7Qkx71+M4IqIJbl+u+ZeKBPYf+9jP9/RyisMCSQn
	 ZszA8F2bPMvLvxObH7pXMfxaNK8ue8oa18eve70u190DnPLo11GEidHLGnKaLXKvSMrbt
	 f1VTJfEfAB1o+A2sNQH+D2y2cbbsaxn/6TxAyuH3nUQkL1k3LqDrZaGlXUWf/uyrqRIGn
	 A8PTu9/7U3mzmVMmOX5lWXkLXuD5uCKMgEbyEyFEM7jSH2gfcC6kRTEJLsw74D6KAWKwy
	 ywMIAkEIOtK/Ya0mIaG2ksUWAls9tSZMJydbjZL/p5W3r6vbfXDNa3/nf0akbNtc2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=05SoM3a3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E0B606A31D;
	Wed, 16 Dec 2026 16:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=05SoM3a3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF4121F01562;
	Wed, 16 Dec 2026 16:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437978;
	bh=QK9QXcdpTSQKaKzH2GIGLyvuyQYbXCSdcuiW4OubuW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=05SoM3a3zlaKN3pazenGTm6LUZ7QuLqwm2bLS7hhROHr4T9kOYNAOgzPxHYlwQXST
	 hxhMTFnrXLrCQ8qPq9bYdqGkHogvwvxsSROKZ9jfIPFPErrUjcMkFE5w0Mad0q5d4Q
	 PavMhirDZvIM/8r2SJR1e2Z13lxRZRHkpBJN7wOk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <lkp@intel.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 177/986] tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
Date: Wed, 16 Dec 2026 15:40:36 +0100
Message-ID: <20261216145333.763809951@linuxfoundation.org>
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



