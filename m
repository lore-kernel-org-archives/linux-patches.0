Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442663;
	b=4g2kSeCZeff2Kq8YBlZQKili9uTgQAq4M/HcgGX4EsCNXT7b5w7fFKuONYtESF76lpdw
	 Kgi4km9avm0y9LmYmikB2t9ScKMLQb7KX0mmbDFgPln0Z+qmZxL6sagzCD7lv3/6u7GUx
	 wl7FOY5OB7z/S3KL0euRk/9+TX0kNJ/lcpE+28zyUDA+Xb4ERKn8g5XhmJVG3txQt/+2J
	 D5ygZLC1CysayKD1duVT8RSIrprk/vg6wqbfRFSERdR3iCAywZUHfWcOuc7byYpk6F99A
	 vEU20Z6NJZO0G08VVrlQhHZ6e+BIvzygfbTxqVyf9O5fY6Nrs3pnE0PddB4YCMT7t0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Va3Qm1R7y6Ku9H7LjxcwNAQn1qWYZMMmwQ9x1haH6sk=;
	b=oq0aaD7YCbtuNwHNHQFsPHBY9yLJ/7KOCO+9pznT16BkEPN/EfGEOGALVHKxH02qO+N2
	 xtpo/Il1Yx7ag7ooMy3IAXFryzeptVdjT9TVDFtoC2jZ08f6jmrUZRz1ew0ggEsT7a5K7
	 EZIucttO0fCHufODpYvdUIfweerxak4YOYL5LsRYLsJl91Tpu1BmD2YtoN9F28WeN4G3b
	 bbOPMJc1/eRLj26FCbuq1wKqIv4RWyWhs2OJjqIhFPu7T2YkkTKENZKQ7RcZQLn6xi9Dd
	 0aZ2Uf/GARa6PPWG+G/CcvVXgZIryMUNQhy5JZ8dgWaCUXY4GYDoeF5NbkmDBB469rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0IBgnVgO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239F2606A31D;
	Wed, 16 Dec 2026 17:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0IBgnVgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30ABC1F01562;
	Wed, 16 Dec 2026 17:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442662;
	bh=Va3Qm1R7y6Ku9H7LjxcwNAQn1qWYZMMmwQ9x1haH6sk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0IBgnVgOpMvCEIzEzrmyTY9puJ6S5YN1vmHJlQjsOBNvRERUfF1n7icG9b4ZedTyD
	 w+cdnkk2Ukz83s8tBuA7rpMhG/bo+ZdRto7onYFyAcbh2+TSylP2QGsLjQzGnXofne
	 tlAk85iKMgnTK+4URYkC+06XObvYx5N8fJoOrE9k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 114/631] tools/bootconfig: Preserve arrays starting with an empty value
Date: Wed, 16 Dec 2026 15:44:50 +0100
Message-ID: <20261216145257.104676646@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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



