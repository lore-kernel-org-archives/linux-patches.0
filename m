Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870020;
	b=kRCn9O3XWLkYQH4lW+dx+s4sEGAtgUxYYz6q2hG73+f3jNUpmjjKrSw8zrTe+1YIF7qr
	 JUbnG/xd3BPiBrlGBeVQSxCo7oq68oTL9L35B3R9QHJdOzN4UKrBYz0WhGmL2M7Gkxs3Z
	 e3DAlHM7Twh++NrNPrS9upe8PjKHHoJbgBhjUADvy79APNZBiBO6bP4SozpX06H5vJeQm
	 QB3B6+HCJVLrpCt40pp7TFeWvP8enFV7qsbRqijWUeQ/K/Ji0n/zo3AuAmQsLc1tsuUni
	 aPOhguTpThejv0DSnE260tJCXLLisI5isHcJUcxFMTmkQts8U3B+0w+CZJny79zeT0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870020;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oPb+9+07Ic442IUhHt7Qx9QsOWGI8ZhOAVGnh5fV7uI=;
	b=D5xFEObOSfqJHSV1xumlSC5wg8oIfwTuRjM5sjxZoE3rHgZG9bF4MtZp8D2PB50HK0el
	 LkcZmk1+pQxtbCGC0GP4wV1QIOPbn9cy36W1Dp0Uq/sr19MVwhcti7T0/bFxlMrWB2PIx
	 5f3guPoAPEpxXYM6XaxR+YFGmRJ6gkYJ96xiFVyUAjf6OunFw8yw6bfqdfvsFAtgNrMW8
	 0KBZLeAQFt4i/AiXohYTz36rOsdxOC/+X33SHqfA2wZStN2SIri3MR8iVZYEMfylAIlZF
	 JoRPGmErWjjiZVJqN8ye4APEyu0mSjUfzv67zzPnaa1vXW1SqIlLXB2Sdszzjb+P+uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A4knaDa6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F001F606A31A;
	Mon, 21 Dec 2026 16:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A4knaDa6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9AF1F000D9;
	Mon, 21 Dec 2026 16:20:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870019;
	bh=oPb+9+07Ic442IUhHt7Qx9QsOWGI8ZhOAVGnh5fV7uI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A4knaDa6ZuglLFcCQfU7F5Now9nevS/Q4bgb2a+WhoTrdWn7w23NR7v6j+yK5WCN9
	 puN2OFEtkVbhwZ8fsMhPUFdO49vNB+dAfz1BfVcPyzw+6RrgmSI1+illDVcIjgNjMO
	 zR9aTWBFkxDDWAO15eeV34nmCD1MexiAYMt5heQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 267/336] tools/bootconfig: Add tests for unclosed brace position and mixed-kv limits
Date: Mon, 21 Dec 2026 16:53:28 +0100
Message-ID: <20261221155109.583243103@linuxfoundation.org>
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
index af6199d84f7c0..a005a69fe0e6c 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -244,6 +244,39 @@ xpass $BOOTCONF -a $TEMPCONF $INITRD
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



