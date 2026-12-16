Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433181;
	b=LZ2tpl4djxdleZQnY4Dkme2rlcl+kVf9xiu+JOaAxjMPaqkDUUgm8MuhbUX2K3eesfIN
	 7iC+t7hGZy9MdKteih3KDdjMSavUklvq7i4VlJKB2rD9L7Pk2gTLWX5KYj6ntlgm+596u
	 n1AzmQUlgTPgOG45u959uP2rEeQ9m/V4bYA/5ggspGLjhqJ0cQLu9LYL4xn8zAspRXmle
	 v+seyLTpthNcASSwcKYGee+4cefAddoZpcRGId6Y4VSgx8yioOqIwkAaeBw0Z3aTW5Fvl
	 /LeDoSkIuC+xPJmU4YzZGkhSaNoUqlWqOzZywerEwhhw8YrxjSrFj9wj+pHPyctQrQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rCIZi3ZGm6evXqUeyfcKhsJq5tGWVB+uhZ5TuOp4Z9U=;
	b=Q6fHlh69b+WJeTTDby7tqF0CYx2uc2QCXO00YLhxZ+gjjm6atU9X/lxrrwp0gBXB9QwX
	 TEnQzeAKuJvAuU8JFAHBdKulsSywIn/IQOolWGa5fd5XI8A92og7wvm4jPrbCatz+Cg/e
	 LR60XfTHAFzorJvlvDOh8ONJLYVxLXQZ14OqNEk+51ObQorFPxsl241no1UZQqWyD7lId
	 lLlqc6u882D5ylerj2GDIsJEVTBF4RNf2Kc5YAgyWaIgRnIh/tJKg9v3s3+Lv+Lon3k19
	 Ie8TZ3xysWqaRLYJYXKhnFilb9SOkXuZ/gpJmz/ITr1t4yRPZL4VLDeo+iOpxurUEIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vt8OLjAa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E6B3606A31D;
	Wed, 16 Dec 2026 14:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vt8OLjAa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60E6F1F00936;
	Wed, 16 Dec 2026 14:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433180;
	bh=rCIZi3ZGm6evXqUeyfcKhsJq5tGWVB+uhZ5TuOp4Z9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vt8OLjAaDf1KZ8EZlRn+C2ZNAGQKoLQbTTJ9OImQzNwzM5+xK4qrFoD0D0BvKx3D2
	 dVymFDtBv3uayy+y+cgndSo3TSeCCZIBRISUtSrk6XUeAT4TZYgnRA5Qa0QAyt181A
	 FaKJS/YXk5UWxkTbC0bXUG1HpOMjzexNp2O/WiP8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0112/1124] tools/bootconfig: Preserve arrays starting with an empty value
Date: Wed, 16 Dec 2026 15:37:33 +0100
Message-ID: <20261216145345.424359083@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 64fd49ab757c2..91d893e45aaea 100644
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
index a1a03942f4138..8524c2bc4e5d6 100755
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



