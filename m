Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869613;
	b=r4VxU0pF/QU9hv/ZsgnwAl1piTd6KUoDuvLxdQlf4E9yr/lCGGoz4QgENqpXNPj8cJL5
	 GKOdnntdOJTQN925gBySv5GMNTLLTcXrHoDAELFft8EE7vMvr74FE4gHUYMtSYDeygvXT
	 LncZ/sb2QvScH/inWwJJsypyuqsbThGL6SQXM3qcUxIurg7vUUliykoT4rE5L8T+YeAeB
	 XM8XKZCHTTPn+ASNMwcjv2wNufKEN4DrL7zc/I44Y6ZdqCme0QtS4HNbtTyapQGSJHghy
	 DppsO/ZeIOfOMm0jm4fWMBxQ6vmPtuVR46Q6bIGrYZp4sO4jl94i8P74dsZ1FiHTmkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7iwExnuoQ1+un+UOblSKshmTHa4al/iQn9kmS5wOHmY=;
	b=CF+GT9EH/e4qLcrI3J5yoCD97Bd2DFcXdt3EIQVTuTMZIfO5DfpdKEEuIUTovDAIZURR
	 Bkimojb9oM+UdlzuJ9VUXFFaol5SxwyR+KWc9khz1/MyAr+h+3/oU6ubf2ltql+wRpghU
	 0ZXrfvBal4wvy8pdmUKU6v8nIyzEQcLe0OhzKvUzU/x8BNbe1ShB4y0KqbCEB+MFs+f9/
	 gbbRNwK8bS7/6ldkK5SVLqDbovZh/70xicBz7UPUWtsFCxLw/PN+9+rOH9cSk6gflF9tg
	 9nisi8NjBZBoyp6/CVosWPgg6SVptHzQVczJGbepb/hZymi/LUFv7J9O/wN2Sf24puQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lgQc8Elm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E9A606A31A;
	Mon, 21 Dec 2026 16:13:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lgQc8Elm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B5C1F000D9;
	Mon, 21 Dec 2026 16:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869613;
	bh=7iwExnuoQ1+un+UOblSKshmTHa4al/iQn9kmS5wOHmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lgQc8ElmJpjZFZ3kQWWuU4g8pTdkhZ6gQ/ZDmtIe4SG466HgVwbVBHj/QmZZgdW05
	 +5hk1xj75o89M1LL5fSB+xtsEUWmRllC437qE1XLefXc/rGZlEXAf9IwmnHYxW7aoL
	 pQxFnIZ2HAZJ1Ekzgmbw1vJRc/Wdo4LyjawJZg7U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 079/336] Revert "perf test: Skip failing perf test aslr test case"
Date: Mon, 21 Dec 2026 16:50:20 +0100
Message-ID: <20261221155105.167288024@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

This reverts commit 0338b8a3abd165e0c95add4ba347957370753a06.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/tests/shell/inject_aslr.sh | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/tools/perf/tests/shell/inject_aslr.sh b/tools/perf/tests/shell/inject_aslr.sh
index 6ee4c8b5c8503..68911777f1059 100755
--- a/tools/perf/tests/shell/inject_aslr.sh
+++ b/tools/perf/tests/shell/inject_aslr.sh
@@ -134,14 +134,8 @@ test_callchain_aslr() {
     echo "Callchain ASLR test [Failed - no noploop samples in original file]"
     err=1
   elif [ -z "$new_addr" ]; then
-    if perf evlist -v -i "${data}" | grep -q 'sample_type:.*STACK_USER'; then
-      echo "Dropping stack user sample as possible ASLR leak"
-      echo "Call-graph dwarf not supported with 'perf inject --aslr'"
-      echo "Callchain ASLR test [Skip]"
-    else
-      echo "Callchain ASLR test [Failed - could not find remapped address]"
-      err=1
-    fi
+    echo "Callchain ASLR test [Failed - could not find remapped address]"
+    err=1
   elif [ "$orig_addr" = "$new_addr" ]; then
     echo "Callchain ASLR test [Failed - addresses are not remapped]"
     err=1
-- 
2.53.0



