Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444444;
	b=OsDCMPpyVF3rAdsDE93V1gelgYyQI26zeOVDPr3cBLn6EQivQLq5RYfHeycYf75s1S3n
	 5ZiolmkSlVhofkiQNWimzuwkknAwpvaWylAnhuo3jjLZPVLilLFu+EZVHzOlfZCUX0/7G
	 UGRSr1QmSzGon9z1nbNvoH9j3yA5M2cTKSlC41dCTu4OBWt+go2FTLtG/R7oymJ5nAviS
	 W6iTxZIJyTgsVGzdNIsAnWASFJWJ8Q4U80EEcmI5Qu2mo9Tkx2FE+aD4GghprZnP4ACbl
	 nxfbafkjnVHitY1kExEaM+BW5qXpPLyFHaZc8lKoEhUlX8zNBM9aUds5NaapRnrX64Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q0ingquLO0XqxidGiINHbAIZCPbyfQK1IIHxmfsDbg4=;
	b=cnLFcKoA3IbHRzK/+cRGOsOtr8ZCrvmukonhQ0YzLjDY70IF9MX6QgIzJmIHeniQ8/Xf
	 OwMdZhRwtpscdgcZQqkOdXG1fPyebxSfkl7SX03Nk1KO6iIrn0Ok4UFxf5WqGu0s4QI1B
	 Vurc8eQXDv+NJLIc3+e5DB4hAixO12/5JIi5fDB/ojjRClDDlNnxPpP32wwvSU8qnHffz
	 1uQ0gCxjsPUfTO7uXQxiK7dKQ9/qDQMIEG6WJrTr7GJ3LpoCC1Td5OxW4SZRUdHSYzSyI
	 sUWvWhsDOISti8+xrPxaVold4jiIq4i5HQqh+hdENBh6iNn39fZxHAid5q+aVzKQdyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QjHGtfuJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC15B606A697;
	Wed, 16 Dec 2026 18:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QjHGtfuJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C55D1F00936;
	Wed, 16 Dec 2026 18:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444444;
	bh=q0ingquLO0XqxidGiINHbAIZCPbyfQK1IIHxmfsDbg4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QjHGtfuJPEX+HNaf5kexN+b6APGTIvk94JeBx04f4mUeOFPGRtVC/dLpFll4nRB7X
	 I7tXwlrCXiv3pOE4PQaQ2Ff4jPeuIjWPPVYx/wBfL11EkELV7qaciCbBUe21w3VyhQ
	 XdvcTgSZ8xLd3X4E7reGjlnp54Alu5+/9kVBhbEk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 110/540] tools/bootconfig: Preserve arrays starting with an empty value
Date: Wed, 16 Dec 2026 15:46:07 +0100
Message-ID: <20261216145249.083522579@linuxfoundation.org>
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
index b2f0b7e98f7ab..8385e93fa9955 100644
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



