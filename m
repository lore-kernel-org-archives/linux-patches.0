Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869947;
	b=mJ63VhWj0pA52wquy9JYhHfs5afrAZWh6ZF7oKbuE+8ZOEQKv7LiiLIzcAsd+EwwMvTJ
	 uGpHwJOR9/IDuNEU87+h8rd9i2XoOJhaz8XICrwOi5RGne0K7lmn/6hVwIiJfHtRlNPIn
	 Oo+9yGdWcnchh2bX+MX6TH/mUhC6FcoqeVZ0R++QXo+ohQ3iRl0GeNCIfyCGmGoiZQ+MU
	 D3RyzN+OeRc4pXq+IgskbmscgliOTOim3cdSPqxZlmNcGLalAUSJaUFHu1aIuYBwD+oPB
	 ZpOhwcHybcUpSsXOokBy0fQRDVXhuRJTf3/pLdJmV0bnQ45w5bTkAdU6Lw3cV20MkPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869947;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C1fVMHzkIM7BHK9m9htWSQxK7mr0PARi5ChmK8UHMQA=;
	b=ed6G+Cm6GsY5dCrJCwVZnIzJCaGq6meUbEOuNASP/oazXAJvCb302Tt5G2hBRmoZvrI+
	 k50SQkAQSr0CUjsCzozqb8URJUaRKBXvg8gflwOWUpHFGD+AfX5k/Cpxe0o5tgL1r0+nM
	 XmA7IS7eauKdLbMxfI9sTHRlQTzRPBLPcXfDKcplh58QDzaMsF2K3Js+w1V+LUAgK7ofC
	 SU+7TbVfG6VNqQy7ZpZTCbBJy78BdvqtlgjeJJAizWpN4T91bQnDQ0q2066ljw4Xud2ps
	 /GJIO3vcqSl4LVVZGdZqtjanNLh33iY7OzK4b7CoF0sGhH0/6uNIenFBYeUqjzo7JMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rPdpfcgS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703C2606A336;
	Mon, 21 Dec 2026 16:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rPdpfcgS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1CBE1F000D9;
	Mon, 21 Dec 2026 16:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869947;
	bh=C1fVMHzkIM7BHK9m9htWSQxK7mr0PARi5ChmK8UHMQA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rPdpfcgS/Yrb3/2lK3zm3KatifIG1NA5yGy/nFm5ddODVtfxrK1YiCDPRG/gkYX30
	 H7WPhKNDm2RxlDUeF7f5xXGqyQ022pT4P1ngTqSbJ80S3+NaCzK/ffqZvo3dkc/SFK
	 u0iXyulPCeNhotxtgKfdhVvlw8nT6OAjy1JIksHs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shradha Gupta <shradhagupta@microsoft.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 223/336] tools: hv: Zero unused bytes in KVP pool records
Date: Mon, 21 Dec 2026 16:52:44 +0100
Message-ID: <20261221155108.560030046@linuxfoundation.org>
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

From: Shradha Gupta <shradhagupta@microsoft.com>

[ Upstream commit 897c1d85422e9c96f3d8ac8ebe11426101911eb5 ]

KVP pool files store fixed-size key and value arrays. New records copy only
the supplied key and value lengths into uninitialized storage, but the
daemon writes each record in full. This can persist uninitialized heap
bytes in the unused array tails. Shorter value replacements and
string-based deletion compaction can also leave stale data in those tails.

Zero new records before populating them, clear values before replacement,
and copy complete records when compacting a pool after deletion.

Also clear unused tails when loading existing records so GET and
enumeration do not return legacy residual bytes. These sanitized records
reach disk on the next successful update to that pool; loading alone does
not rewrite the file.

The record layout and logical key/value strings are unchanged.

Fixes: db425334e5bb ("Tools: hv: Fully support the new KVP verbs in the user level daemon")
Signed-off-by: Shradha Gupta <shradhagupta@microsoft.com>
Reviewed-by: Naman Jain <namjain@linux.microsoft.com>
Signed-off-by: Hamza Mahfooz <hamza@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/hv/hv_kvp_daemon.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/tools/hv/hv_kvp_daemon.c b/tools/hv/hv_kvp_daemon.c
index 1f64c680be13e..d57729f60de3f 100644
--- a/tools/hv/hv_kvp_daemon.c
+++ b/tools/hv/hv_kvp_daemon.c
@@ -203,6 +203,7 @@ static void kvp_update_mem_state(int pool)
 {
 	FILE *filep;
 	size_t records_read = 0;
+	size_t i, len;
 	struct kvp_record *record = kvp_file_info[pool].records;
 	struct kvp_record *readp;
 	int num_blocks = kvp_file_info[pool].num_blocks;
@@ -248,6 +249,15 @@ static void kvp_update_mem_state(int pool)
 		break;
 	}
 
+	/* Discard stale bytes after strings in existing pool records. */
+	for (i = 0; i < records_read; i++) {
+		len = strnlen(record[i].key, sizeof(record[i].key));
+		memset(record[i].key + len, 0, sizeof(record[i].key) - len);
+		len = strnlen(record[i].value, sizeof(record[i].value));
+		memset(record[i].value + len, 0,
+		       sizeof(record[i].value) - len);
+	}
+
 	kvp_file_info[pool].num_blocks = num_blocks;
 	kvp_file_info[pool].records = record;
 	kvp_file_info[pool].num_records = records_read;
@@ -327,8 +337,7 @@ static int kvp_key_delete(int pool, const __u8 *key, int key_size)
 		j = i;
 		k = j + 1;
 		for (; k < num_records; k++) {
-			strcpy(record[j].key, record[k].key);
-			strcpy(record[j].value, record[k].value);
+			memcpy(&record[j], &record[k], sizeof(record[j]));
 			j++;
 		}
 
@@ -383,6 +392,7 @@ static int kvp_key_add_or_modify(int pool, const __u8 *key, int key_size,
 		 * Found a match; just update the value -
 		 * this is the modify case.
 		 */
+		memset(record[i].value, 0, sizeof(record[i].value));
 		memcpy(record[i].value, value, value_size);
 		kvp_update_file(pool);
 		if (debug)
@@ -406,6 +416,7 @@ static int kvp_key_add_or_modify(int pool, const __u8 *key, int key_size,
 		kvp_file_info[pool].num_blocks++;
 
 	}
+	memset(&record[i], 0, sizeof(record[i]));
 	memcpy(record[i].value, value, value_size);
 	memcpy(record[i].key, key, key_size);
 	kvp_file_info[pool].records = record;
-- 
2.53.0



