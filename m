Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440766;
	b=y5kS/O1QVGvePngzB3oe2EWaJ9s28lTqpF0t9C+kf2PVYjGa86J1kOc+xd7HuovP0Pc/
	 mF7mGFMI2jMUa8K/kqs2GKRpX4kIZU6ZfFi/+XRtS7F7SqMJ2lHZDeI3dUePXUauBdl8B
	 o6NvzpQUhYLBF0D5kkQsNs/1C9p71zl/aeCcnPDBZ08DzZ9myfrOchYIwqM6A+S6+bPRa
	 t4SucXX811OcfegHOFwZgjhGIL5qPbBiueqS6d4WgOlP4fMdB/kzFRbn7TOthYZe45+4M
	 X0smxgA2U+4DSqLLz7MyAIhH1yuU8yHY3G3SCCHiixJqXMme1KK3/hnLA6iTaAJjgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J/7N/Dfby36kQXneZ2jOxy3NwjL+Hqxh7PNfU2wMviI=;
	b=egf2jfjjjyAlTVJA5cRRMIKrjG9BW8ZEtGMPa7FQ+QpSh2o+IH/iCHdFQ56PD9UZyzdW
	 ZLKaUgLEr0cENq00ZZsN7zlNAYV0ne+QBOVhrYZ0MPyYuuXcWPGqWfBIlqatghvW6Wevt
	 8mJZAv6ahCRsOnsdcJ+G5Q9sIbxsO/6SCG7+HeIw0VvHqo8vLMbgx1iCqanmx9v9pPfhg
	 6As43ODopW+VjbZeE4AiAlbJlXMsh3cYCR0LtCawnMuot9q1DicOTdxJ5wq0Jwpj3C4Pz
	 ZtNwG5pOHg5dQJqaOuuA69ZSU+8ESFtnqVHLEfYkJ3HvSitC72qks2EfDJrxE/Z98oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="X/RI7jMP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30DE606A6AD;
	Wed, 16 Dec 2026 17:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X/RI7jMP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 060941F01567;
	Wed, 16 Dec 2026 17:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440766;
	bh=J/7N/Dfby36kQXneZ2jOxy3NwjL+Hqxh7PNfU2wMviI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X/RI7jMPHDD4tJy+O8SvDI2zTmrpNB5ZS2aIfor2LJDY62fclbQBMtu5M4/1m1cvL
	 99UlDtJ84y5Dlr80nwLEc4RKlStIajW2zmwBBGddxpaYnEqdv478aW2OlBzCFDRW44
	 U3JudV3tJyfSraXfA1OxFgKZmyqQ8XxGRuClDePA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 147/747] tools/bootconfig: Preserve arrays starting with an empty value
Date: Wed, 16 Dec 2026 15:43:37 +0100
Message-ID: <20261216145309.625149454@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index edfb6ba3e8673..fea5181aac7ae 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -140,7 +140,7 @@ static void xbc_show_list(void)
 			break;
 		}
 		printf("%s = ", key);
-		if (!val || val[0] == '\0') {
+		if (!val || !xbc_node_get_child(leaf)) {
 			printf("\"\"\n");
 			continue;
 		}
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index d2e9ddc40769a..3d1e5c38ed70f 100755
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
 
@@ -157,6 +158,30 @@ $BOOTCONF $INITRD > $TEMPCONF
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



