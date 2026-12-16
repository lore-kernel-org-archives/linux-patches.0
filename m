Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436959;
	b=lwzZPZgIxjN1/xGGPVdY7t6+aQ/jRwAKcT2TCAOho81I1lMzxIt8lul/fFOlNPAwb4ou
	 XFyY4saj2vd1IPzDGYqZE+fSqRD3DA1H2pNoUqkwHgcNtFOinHd6uQtRnztwfTV7NrfOO
	 S79pFoXgvqSMqj4A0LOM3M0WrH4vVWaWeEchwmk4+ZO7x8K6/l/jqXgIq/w3WiDRtSPKY
	 pOpGyTap7eI0VVU6B98swVhMq3QUkykVUG1Y3tqB1L6W0Xwxc5VJzZsi1AGbh0cxfqapH
	 DVGoSTStoVif2hh/ly0h+li1665y68JJ8dWijcLdO1s8Z8hNperkS50qroFJ0FjXzFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436959;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ku64JNNXUsKa7+MTljot+KsBB06RNSCJJSiFuPpqp60=;
	b=pq6A+waP1JLpA3YldpVfxrz6gpkt8IDhzQhpfG2+3ryUaC5sQua8E3EqlKfDH40OKbdA
	 kH7I3CPNgBhSdqWY0yMU5YvY3CIxfxd7R4f7mtPIxzT+rfgJSwg7wWh/KcAgEEqiVggRa
	 JFkIBTp1RzTLb/ImSd4bq3SD3oS+7twcqNim0hTtGHkxsWczbIz4GnzHL3tcuHEyDZpkz
	 lsSASX0OMgTYNISQ3AtRZdE0IIylrjKFJ0y4E7kFwUT+9xGqA1oP45oofjs1Oa1kexXUB
	 SI6zP+Zb6yMmzvt+Dj32tnUTSaH9tc7ZNsDGkGC76FoeHUg9PZntf+p6PZCe4piZ80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M6S62JZ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A9F606A31D;
	Wed, 16 Dec 2026 16:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M6S62JZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C8D51F01565;
	Wed, 16 Dec 2026 16:02:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436958;
	bh=ku64JNNXUsKa7+MTljot+KsBB06RNSCJJSiFuPpqp60=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M6S62JZ1CIMcLrAkzaijpa2tn32jkZQNKEYh+pAiR+QtI36iF16n1PEwxR9qLSf0+
	 DQxisc/YbQwwUzLRXHku6h02hdfoz6ybG/PM5+0YTjtW5Bn7XeVxWyqPvmfw9+GtAX
	 R9zkN9frAyuHnAlIlUlm07u2ejUg96bbcKe3TCSE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 119/986] tools/bootconfig: Preserve arrays starting with an empty value
Date: Wed, 16 Dec 2026 15:39:38 +0100
Message-ID: <20261216145332.460364373@linuxfoundation.org>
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

From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>

[ Upstream commit 1eaf3cfb74c6b4efd1cc76835cd77316ee2b497f ]

bootconfig -l treats an empty first value as a key without a value.
When the value is an array, this drops every subsequent entry from the
output. For example, 'key = "", "value"' is printed as 'key = ""'.
Reading the list output back loses the second entry.

Check for a child value node instead of checking the contents of the
first string. This lets xbc_show_value() print all the array entries
and keeps the existing output for keys without a value.

Add tests for direct arrays, appended values, nested keys, empty
scalars and keys without values. Exercise list output from both a
configuration file and a test initrd.

Link: https://lore.kernel.org/all/e716b73c17e214705729996a0aa3bc45035a1a01.1795356673.git.edumucelli@gmail.com/

Fixes: e4f70b7badb4 ("tools/bootconfig: Add list option")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/bootconfig/main.c             |  2 +-
 tools/bootconfig/test-bootconfig.sh | 27 ++++++++++++++++++++++++++-
 2 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index ebb2b3da8a8fe..e14d2e76673f3 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -174,7 +174,7 @@ static void xbc_show_list(void)
 			break;
 		}
 		printf("%s = ", key);
-		if (!val || val[0] == '\0') {
+		if (!val || !xbc_node_get_child(leaf)) {
 			printf("\"\"\n");
 			continue;
 		}
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 9d7a86d8ff7fd..32fac19cb383a 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -14,10 +14,11 @@ ALIGN=4
 INITRD=`mktemp ${TESTDIR}/initrd-XXXX`
 TEMPCONF=`mktemp ${TESTDIR}/temp-XXXX.bconf`
 OUTFILE=`mktemp ${TESTDIR}/tempout-XXXX`
+EXPECTED=`mktemp ${TESTDIR}/expected-XXXX`
 NG=0
 
 cleanup() {
-  rm -f $INITRD $TEMPCONF $OUTFILE
+  rm -f $INITRD $TEMPCONF $OUTFILE $EXPECTED
   exit $NG
 }
 
@@ -159,6 +160,30 @@ $BOOTCONF $INITRD > $TEMPCONF
 cat $TEMPCONF
 xpass grep \'\"string\"\' $TEMPCONF
 
+echo "List output preserves arrays starting with an empty value"
+cat > $TEMPCONF << EOF
+flag
+empty = ""
+array = "", "value", ""
+append = ""
+append += "value"
+nested.array = "", "value"
+EOF
+$BOOTCONF -l $TEMPCONF > $OUTFILE
+cat > $EXPECTED << EOF
+flag = ""
+empty = ""
+array = "", "value", ""
+append = "", "value"
+nested.array = "", "value"
+EOF
+xpass diff -u $EXPECTED $OUTFILE
+
+echo "List output preserves empty array values in an initrd"
+xpass $BOOTCONF -a $TEMPCONF $INITRD
+$BOOTCONF -l $INITRD > $OUTFILE
+xpass diff -u $EXPECTED $OUTFILE
+
 echo "Repeat same-key tree"
 cat > $TEMPCONF << EOF
 foo
-- 
2.53.0



