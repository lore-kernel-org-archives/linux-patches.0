Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869225;
	b=t+Retp84A5M6ujQ0SdsmgZb1HJOqO12BN+6TGSWBwVHX4O1R/0HK6WjfBrwZ6MWYZ5Ni
	 gAbhiJQ5bmPeOz9MDrafB7bW4bUr5BkFl/k4GKGkdw5SPDpeeFp20zfv5slEf9PQ7MocM
	 JPRR9HoecSFGV7ik+VG0eI+CVDQgu8VKDHgVoq0C866yam1pFUGHI//n1RAXUJvSXcypd
	 xHHrGYI+QiU3jGtNTLopAnLGblCZow7l0y+67sA04Nt3i5miRLdYDGBLGK+8etUTMNdLV
	 omCaFZp1AZuKH1s6T1VxK4mPjTAfeGqMtH1t3ayregAWuPl4Pfm/kSQer6B5qu2Nfuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2Jf6pJos2CXK3GHJeCj+gQhq+Wyt1sJdFhxiVzuPv4=;
	b=RJJGWpg3g+/vpdGlJ0kv32KZi6DUNiw5KCfxk+0BB85FI3H2CCzmbUCdT4NBeIRlYNab
	 bP/Sp/ZD4q3/9RGKlxH7SkSldNe9btuCXlr8SWYeY1b42j3pPb2jqNNG/heCqtr08wEJ0
	 uQJvW6Chq4Df9l5eQCjCblPsxHUAX6W2Xj8Joxc153RpLSwuZ/asA0w81Hl51/zLG1emH
	 X33F3QMKGG0qqU/dtfy6vd0teTj3nB2z9N3+/3kKBmenO/4BkC5/rl2UREE/vBHubvoin
	 qkU/e8rJ26eqPu22aLXtJmx9/qYALu6tP9A12Lwt5vC03FIalkEQocbbbCdnFEH4X1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BU5Acsv7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E64A6606A333;
	Mon, 21 Dec 2026 16:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BU5Acsv7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C1C81F000D9;
	Mon, 21 Dec 2026 16:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869224;
	bh=H2Jf6pJos2CXK3GHJeCj+gQhq+Wyt1sJdFhxiVzuPv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BU5Acsv7veNyAjcKJ1BpOwgrLiOo5OA4a+MuDAWxX4mgprie3AMC4iUKiGeG36eUv
	 Z5zRHcGYOplxtqoPYXBjR3OZpI9k57B5J1Jgks+HBrihbwHkscVOrBN4zv3nv46jEQ
	 FKi8EzELIVElDQ0Mj5kxyLYNhqH/cOdAoG2nPpmM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 309/359] tools/bootconfig: Add tests for unclosed brace position and mixed-kv limits
Date: Mon, 21 Dec 2026 16:53:29 +0100
Message-ID: <20261221155113.213689001@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit ce26f15d878137e30c1dfc7c4fce9aac88a08c5c ]

Add regression test cases to test-bootconfig.sh for:
1. Unclosed brace error position reporting in xbc_verify_tree()
   (verifying both samples/bad-tree.bconf and a multi-block config).
2. XBC_DEPTH_MAX (16) and XBC_KEYLEN_MAX (256) enforcement on subkeys
   under a key node that also has a value (mixed value+subkey).

Link: https://lore.kernel.org/all/179530931973.109991.15787416583892751589.stgit@devnote2/

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 002a3dcb5ed4 ("tools/bootconfig: Return parse errors for standalone configs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/bootconfig/test-bootconfig.sh | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 8624bbbf39347..54930c364f0dd 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -253,6 +253,39 @@ xpass $BOOTCONF -a $TEMPCONF $INITRD
 $BOOTCONF $INITRD > $OUTFILE
 xpass grep -q "value" $OUTFILE
 
+echo "Unclosed brace error position"
+cat > $TEMPCONF << EOF
+a {
+  b = 1
+}
+c {
+  d = 2
+EOF
+echo > $INITRD
+
+xfail $BOOTCONF -a $TEMPCONF $INITRD
+$BOOTCONF -a $TEMPCONF $INITRD > $OUTFILE 2>&1
+xpass grep -q "Brace.is.not.closed.at.4:1" $OUTFILE
+$BOOTCONF -a samples/bad-tree.bconf $INITRD > $OUTFILE 2>&1
+xpass grep -q "Brace.is.not.closed.at.2:1" $OUTFILE
+
+echo "Mixed value and subkey depth/length limits"
+cat > $TEMPCONF << EOF
+k1 = v1
+k1.k2.k3.k4.k5.k6.k7.k8.k9.k10.k11.k12.k13.k14.k15.k16.k17 = v2
+EOF
+xfail $BOOTCONF -a $TEMPCONF $INITRD
+
+awk '
+BEGIN {
+  printf("root = v\nroot.")
+  for (i = 0; i < 255; i += 1)
+      printf("a")
+  printf(" = v2\n")
+}
+' > $TEMPCONF
+xfail $BOOTCONF -a $TEMPCONF $INITRD
+
 echo "=== expected failure cases ==="
 for i in samples/bad-* ; do
   xfail $BOOTCONF -a $i $INITRD
-- 
2.53.0



