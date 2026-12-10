Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912524;
	b=apLFytAq3mUqGRvOJtxyLn6uZT4SJLCZ/08NCRI/8FiMlQAKezo2yjIp/FIxIU2PAQw1
	 ztWZp7JCwoJnFTBGuMSBWWovs3EZafi+kG3ctbb2BUTbXHHuc8ekrI61TXNcegOAAgDpX
	 Dj7/wvvxv1axcQhOh0usqNQVMgFPcIn63feE50b3BV1c8TnoY1B2O+uSVdYoivsgM8/6V
	 sT3Du0wfSAOyNw6v72srtsJxHSgUGAO6B0NHx5UelegjNQgNb6uWzgewQhoS6hHW5mKnz
	 HkxDIoQ0dXclMvDSCPem72pMVWLptVj4ukS9Faf7vk10aN0I8LhCEChTC4HVyBUBRFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hKBupMqwMTYJhwk8+is0Nz3anCCf65Ie9X1hClH7Cis=;
	b=BmpwVRHWaSCq6c8/vZHpddmrhkkcYmo8FTKpDlpi26YM9lrkauY93qrmC85/iL1yxAib
	 EfqZghOpB2BLdeg3wsXjCoYx5QOCnMQbdqpecPJLpjjLMJtG6OLPd0bU4TWMZK8YFo9Ad
	 Qmy65Aep0yKkE1+Ac4JLQh008TJFJ9Ty4Zpl6fiCDU68ni+VGjUCLyvYnZ1cHxURtk//2
	 3EIrsyeVTUM25nfMDY5UjBibox+q3Ti6sRPviR1pHkY8N7eqhdZ6mzYqedMyeqBt8JqEQ
	 4xmJqbjP7brAlWZtolfRG1Kxyvq8H+uZTPzrGwGai53XHvgExTwR0aL1VBIj8/jcSWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJaL009E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC7D606A32D;
	Thu, 10 Dec 2026 14:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJaL009E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14EE41F00A04;
	Thu, 10 Dec 2026 14:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912524;
	bh=hKBupMqwMTYJhwk8+is0Nz3anCCf65Ie9X1hClH7Cis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IJaL009EMQq9jwJOSQldKFGqWcygRDQ99BSHimPWKSpVCb8b0/dmA9dcbkWwTNS6s
	 B0VUrGODoEfkiOD+WHkqpGF2vEv3freW2JWlk5vV1x9IOzo9NsaeRfQDtcjlSe2qs6
	 rfLXUEi09uSfULPDITms9sJGjSNP8k9OaEiaFUOw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 315/588] lib/buildid: Limit the number of ELF notes per parse
Date: Thu, 10 Dec 2026 14:36:27 +0100
Message-ID: <20261210134040.113915791@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 12af212c4ffacd548a78f9383977ce6ad1f7ac42 ]

parse_build_id() causes a hard lockup if an ELF file's PT_NOTE segments
are full of empty notes.

The note loop can walk all of p_filesz if those pages are in the page
cache, and bpf_get_stackid() on a BPF_F_STACK_BUILD_ID map can run it
in NMI context or with IRQs off. A note with zero n_namesz and n_descsz
advances the loop by just sizeof(Elf32_Nhdr), and all MAX_PHDR_CNT
program headers can be PT_NOTE and cover the same range of the file:

    U32_MAX / sizeof(Elf32_Nhdr) = U32_MAX / 12 ~ 358M notes per segment
    MAX_PHDR_CNT * 358M          = 256 * 358M   ~  92G notes per parse

The fix used here is to cap the number of notes walked per parse, as
MAX_PHDR_CNT does for program headers.

Fixes: cdbb44f9a74f ("lib/buildid: don't limit .note.gnu.build-id to the first page in ELF")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Andrii Nakryiko <andrii@kernel.org>
Link: https://lore.kernel.org/bpf/20261203163126.48697-5-mason@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 lib/buildid.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/lib/buildid.c b/lib/buildid.c
index c8b937da924a7..34c85ad1ba4b9 100644
--- a/lib/buildid.c
+++ b/lib/buildid.c
@@ -11,6 +11,7 @@
 #define BUILD_ID 3
 
 #define MAX_PHDR_CNT 256
+#define MAX_NOTE_CNT 1024
 
 struct freader {
 	void *buf;
@@ -192,7 +193,7 @@ static void freader_cleanup(struct freader *r)
  * identical.
  */
 static int parse_build_id(struct freader *r, unsigned char *build_id, __u32 *size,
-			  loff_t note_off, Elf32_Word note_size)
+			  loff_t note_off, Elf32_Word note_size, u32 *note_cnt)
 {
 	const char note_name[] = "GNU";
 	const size_t note_name_sz = sizeof(note_name);
@@ -204,6 +205,10 @@ static int parse_build_id(struct freader *r, unsigned char *build_id, __u32 *siz
 		return -EINVAL;
 
 	while (note_end - note_off > sizeof(Elf32_Nhdr) + note_name_sz) {
+		/* set upper bound on amount of notes we iterate, over all segments */
+		if (++*note_cnt > MAX_NOTE_CNT)
+			break;
+
 		nhdr = freader_fetch(r, note_off, sizeof(Elf32_Nhdr) + note_name_sz);
 		if (!nhdr)
 			return r->err;
@@ -246,7 +251,7 @@ static int get_build_id_32(struct freader *r, unsigned char *build_id, __u32 *si
 {
 	const Elf32_Ehdr *ehdr;
 	const Elf32_Phdr *phdr;
-	__u32 phnum, phoff, i;
+	__u32 phnum, phoff, i, note_cnt = 0;
 
 	ehdr = freader_fetch(r, 0, sizeof(Elf32_Ehdr));
 	if (!ehdr)
@@ -271,7 +276,7 @@ static int get_build_id_32(struct freader *r, unsigned char *build_id, __u32 *si
 
 		if (phdr->p_type == PT_NOTE &&
 		    !parse_build_id(r, build_id, size, READ_ONCE(phdr->p_offset),
-				    READ_ONCE(phdr->p_filesz)))
+				    READ_ONCE(phdr->p_filesz), &note_cnt))
 			return 0;
 	}
 	return -EINVAL;
@@ -282,7 +287,7 @@ static int get_build_id_64(struct freader *r, unsigned char *build_id, __u32 *si
 {
 	const Elf64_Ehdr *ehdr;
 	const Elf64_Phdr *phdr;
-	__u32 phnum, i;
+	__u32 phnum, i, note_cnt = 0;
 	__u64 phoff;
 
 	ehdr = freader_fetch(r, 0, sizeof(Elf64_Ehdr));
@@ -308,7 +313,7 @@ static int get_build_id_64(struct freader *r, unsigned char *build_id, __u32 *si
 
 		if (phdr->p_type == PT_NOTE &&
 		    !parse_build_id(r, build_id, size, READ_ONCE(phdr->p_offset),
-				    READ_ONCE(phdr->p_filesz)))
+				    READ_ONCE(phdr->p_filesz), &note_cnt))
 			return 0;
 	}
 
@@ -419,11 +424,12 @@ int build_id_parse_file(struct file *file, unsigned char *build_id, __u32 *size)
 int build_id_parse_buf(const void *buf, unsigned char *build_id, u32 buf_size)
 {
 	struct freader r;
+	u32 note_cnt = 0;
 	int err;
 
 	freader_init_from_mem(&r, buf, buf_size);
 
-	err = parse_build_id(&r, build_id, NULL, 0, buf_size);
+	err = parse_build_id(&r, build_id, NULL, 0, buf_size, &note_cnt);
 
 	freader_cleanup(&r);
 	return err;
-- 
2.53.0



