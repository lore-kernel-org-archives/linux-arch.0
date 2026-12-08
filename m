Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691897;
	b=Ksgak5pf/5yd/8VU2uwqCFv643FyMmaKoctHpXXmxHtgXVmUc0V4GRlHxHcNgwK6oEZE
	 QQvVUZyrZ9NkSE2FXyWkvVImJ/Wdk2xRlwAlmsf0b5Uo63cNJsFfF61sRoN5S4zUK1BVh
	 gKCQqJxjSDqvRdfCbX/4pDRLvWRm5jHGfWewipUKq3eMNGbUTPxxRLr3C2rDwLlTqTsut
	 y99HLQxw9Phl1PaVWo6epQaglqbjDuCN1/7QHFmIQ1zuaiLGKbjXJqVcG4ICvOeg3CADX
	 64RiB7HflP9o9gTPx56ET/+jPOhPxKIdDPVhI3q1uXfTbvbl7sRCCAb647zRBlPLxWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=AlT8ObC3Vu7m5j/PSsj1WBum2iTtXjpBYsG/abLretg=;
	b=lLLSvsMWP+1HM55CAZY2wiriGHpQVI/Uwiiyd1Qx/L5wWrntN9MEw5IsbQFEDHJqLEnb
	 CgTEot9W38GdV2tfR/E1zOT06E+Xl2s3pyBnSkRbRynNvjslZMyO9dEZmZghZ2hEJ0h0Y
	 OO4S53FiHMWn38mPZ0IhHN7S/CddbDdIG5sZuzUoujO6wxBJCVcqg1pifelOWC+Vlga5h
	 ChCwcFOz9McFR//NH9Xxe+uasXxh1I1Q5KSIRm705CE4rp4eDjMT9DDnX6RIhU2UIZFYZ
	 WLg8d0rkeu5/0HAViKJaF+86gGW1WD26ATWktTBTBEJ1706aiG2wy8CYk7SPMKLJrFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b="Fp//sSrY";
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=sdUj9ert;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70903606A696;
	Tue,  8 Dec 2026 01:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70903606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=Fp//sSrY;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=sdUj9ert
Received: from pps.filterd (m0333520.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B80qDao1938987;
	Tue, 8 Dec 2026 01:04:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=AlT8ObC3Vu7m5j/PSsj1WBum2iTtXjpBYsG/abLretg=; b=
	Fp//sSrYlYWLYynuEbBTjgoydxspCHcW2zwtBeWllhw1HYrYHIxALJN4kRzaM+AV
	BUEJ113FgY7BvVpe4ZJyBbdQ4h3xzPrhNiaDunEbtKYSKBkBeE7gUjhCITXJtVh0
	5fwBtn/52cFlXRc5PCLZieDz0Rj5oXZwYb+DFlPV67+xcHYd20r0LqEh4qUi6Dqd
	RCV35TJMWEAQ0ImjOyUQjoDH0yiAp6l+b6kAYcuf+UCMRTYroHATWCjsdqEbqfkK
	ShoccCqHswxulovZAjNIwxWbwjl4Cr4mtjt/DV7kNEjJOTVBk756TcAeiP7N8B6V
	NgrLDMT+XiOD3oaV2PS8Bg==
Received: from iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta03.appoci.oracle.com [130.35.103.27])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jcanakxan-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 08 Dec 2026 01:04:17 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7MpjaE971151;
	Tue, 8 Dec 2026 01:04:16 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012041.outbound.protection.outlook.com [40.107.200.41])
	by iadpaimrmta03.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4je5ye31vr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 08 Dec 2026 01:04:16 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lNql3/kTtHEnkjB0DhEgqatJl8YJwBke21Cr1GUWtFGw6iWzkb4gklaHzjJClz6GVTjCCYkfMSnBKAVky1sEn8M8PohM9m7O7pGBzLgZI9xLwh22h61ddQxxNuhkRAX523KUYfTHyd1nxaMi3WtSKEKS0ajl5g5QEIypq8kL/1TQVea+4AnabAufvJF5zhv1m7zdWZoU/ASnM1vEBoVW5MyMRXqnJsNHORGZrdTWSgbTU/KBNSM07S8M1pYpCEMGnWDUp+LCKnWoxRJ12xwAn+cn/p+C98cW5+a7On4QZByrvzeJEveJnn0Wu2XNG/B85XRKN3srDZWrRIHYcDhwpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AlT8ObC3Vu7m5j/PSsj1WBum2iTtXjpBYsG/abLretg=;
 b=eL8R0O3YvIDxl6fE1nz4m4VUnMIT7SP3oNnP1m8i5A72bgKLRt6FDh0Et8Se8KQgEzkmdfXGjQRckHgfF7iVMrbtydggs4ao8qnLZph26JPxfSMNIme+6AwZpLhZglP8BpIhlASqFgrb0UkdoBpwnHKc8JVFqOpZ+SHakPHKgomZksjteCtEsrSFVvJ7q7b81+D79Fonw07PnIudbaJdxAA/J3adLjcGIOBxJ8P9YEoer6mec4iJYhexUt6jUrBd6n5t8XPQxhuwJdcAAibg5jUvglEWQfKU1GtSk7jO2+FehpU9k0SA4P6dpsAjQzcUrbWkaQSEhyeTE31UswD/vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AlT8ObC3Vu7m5j/PSsj1WBum2iTtXjpBYsG/abLretg=;
 b=sdUj9ertpKqWh8iBKrpvFWf7cl/YH1nktnNH6a4zq9U2MmuZ839Pfm7NLVO33P8h5bzGRzOFZWbjO4MyzDDPLtHOrGlcY0A9JyEthxmh79oRWodJ4gN1OQeBQyQZfBBNJo6XS7meT2PgW9EWv64nvGeKHeV99jDnQdY0cifiY+Y=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DM4PR10MB6743.namprd10.prod.outlook.com (2603:10b6:8:10d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 01:04:12 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:04:12 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Petr Pavlu <petr.pavlu@suse.com>, Randy Dunlap <rdunlap@infradead.org>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next 3/6] bpf: allow var overlap in read-only data sections
Date: Mon,  7 Dec 2026 17:03:41 -0800
Message-ID: <20261208010400.2462647-4-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8P220CA0057.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:2d9::17) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DM4PR10MB6743:EE_
X-MS-Office365-Filtering-Correlation-Id: 55447d04-970f-4a1d-8054-08df54c72c11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|10067099003|261026140227099003|261021123027099003|56012099006|261102123227099003|261021121427099003|261028144727099003|261022105027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	tZEKiurzIWX/vPd7+pI4sZUQAs+TBZXEbHfSgCTJj0ooEIH4ewbYZNHndNdvQdeFEqDjiUXyuBAFJasnHf4lOfwwKOqhs3ecsmWiAWX2FcVJFXB9IQl3SeXqK6w5CsIhCNrK6L7fovuLor7kT8X1MnFOrzE7yDB1nu/s3RaMi/UzBsV5+jT5+gW9h0oSe8Z5W6ck+lgkkSLp1FJ3UVhu3fcC4puIKRQFEMuIWv+nrfqTUIBvxyIbVBEC3N+/pPMnEPt2pW6Zh+mhNhuP1aOBXzaIt78XOUqexi4AEfIluesXhuYJlGbLgFYvoPejx3CqAUNRyZ6z7340/FlyjHQrE8LqomwOQykAcQCLwuAo07+BLIAgq+hfgcW/H21HskOXmLk2a1JTnu0Atkt5Ha2VGmncpn0K9EKPgQXVC2ykd8lknnNpRAQU6esOmoCOTVDpVmJ1RvI7kjrM/0otm8Ky4pVMWGxN0Wt12CyuQ3OEO1L0NdDQHG3LzAxH6Oi8d0NDooOE2JuLALhCbntwlYAqZYaHOvHd3Jw/3oLCwLdaoKZJMsux+nz25w89vglDnbH9cV/kGXDCx1pZSU3MmwJH6ej9aSziwFw3aDghwH9lY5/UPjF4W1Z4LuHMM/rnFsPCAWmY+TaAngUnahVoKsWITiJ7ohE4zyYvg4nSTVC9sNw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(10067099003)(261026140227099003)(261021123027099003)(56012099006)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?naJgGiALEldMXUVB/yqK28hSuc//HSuD3VOv6n21kE5+O3sW8uzTiyGkkfdi?=
 =?us-ascii?Q?beTiN3Zl/qX0ZcUcas2RMQN3L2z0A6/Mn+MKsdytxV7xUdojcnopvU15tbhq?=
 =?us-ascii?Q?m2GSGg8Z49qYBao3Ge3mod+UPLStMnPkHu5iDRdSVaz1AUG6VPSsMGkkuzmL?=
 =?us-ascii?Q?/4ZDZCibW7OZv2jo9sJp8Qr8Lw1a9tcPvjCAT4JBRJH5Q2mjGy9tQHMpG6ex?=
 =?us-ascii?Q?SXAYVqEHHr+6pJmXBd1IAgRDb4DpZUww+Tu/9yoOV5F5xpbCcawvDwI9ztXd?=
 =?us-ascii?Q?w8Av3Yq6aiOy5mrzEmpaCQQlERr0DBehzYVh5+jyLbZCuzkOFu7XTYPE3Wah?=
 =?us-ascii?Q?+ikzoJSqLJJHT2gylOGsehGqpGFYHTbSjhj9NQ0JIG2vIuCl3UtNvkIQnFNA?=
 =?us-ascii?Q?L3a3NFSs74MMfLDOaJrlk0Ji+NJkDTRtl8pJCc3+ErHFszJwvdbmf+i6yQlA?=
 =?us-ascii?Q?BGGSN/PJAjHTegnZEFyXE0cZZZnfRhRhMJ3moljJGoIoUbz7NSHrXAoE8jVd?=
 =?us-ascii?Q?007REu07Pau5hSclMm6ARTnoZ9RD16Ve8U1CK55G40zI9hEl7VlriSOIq/Jw?=
 =?us-ascii?Q?OJxYs3wlMm3nJSanZ4BUnNlhHrnlZMDosN4WRAQIOrUAtO9G2hbXFwVu4rjW?=
 =?us-ascii?Q?0SRU7y/6vakADn9tdY3Lsb+EbrV50Xim4rRjxUlRsLXq9BaBnLcANnAgeCIB?=
 =?us-ascii?Q?wLAPvDtQJOnQA/vgtBsBKqOOCREKxLLA36KrzfsrdCfyPtqpgasVUl22nZPq?=
 =?us-ascii?Q?wyzeDtKgwOwUGWFMeHFWWe26QibJ9UTN+ANWuyWSvuigdpvYzIg0viCoz9fU?=
 =?us-ascii?Q?iM9pDXVk6s/79K5O1CXpgarI84QkYnwZO9dRE/VhPlpYoAiO8doLBs/T2oOh?=
 =?us-ascii?Q?1ejYNLtABoZZ6wr1ljTsRD2/354rmSZxyNkKnSfoPDohyl5hzQuusl+UMS0S?=
 =?us-ascii?Q?h2MMRNMhOPux7AgCysBU37YxRP4bVPpJkIDgvhjyaCVU3bbHqoQBe2rb6HkE?=
 =?us-ascii?Q?NKYX/wePKd3bJGrODsYSNKWyKKA/o0NJiH/dHMT/ei77T4V6GHq9idH5RzIg?=
 =?us-ascii?Q?9tJZBfX4YsVUpGuFQEhAelSyXzXzmUMw6zFDO6VSAX+kLCASHjW/14Q103Fk?=
 =?us-ascii?Q?A7nKylAXTy6dABiJXz4tgWSHLuRg2FhurQIHrzotZqK7KagmgTJwXwa4itZu?=
 =?us-ascii?Q?expXsu4+q7auDKu/u6JR8fWmPMwuI2keRGn1Q1743Nz2YXjA+er3UPOjEmyD?=
 =?us-ascii?Q?dxO9OQRP+YCZ5sjaMZWDwOCOxeaeXWNgwTCg0BwnbiFckVNPV+FSJw9f57Uh?=
 =?us-ascii?Q?NvksVVtAOhz8UlIwXNjWuOUpYUbKC8iiNvVF7H0OGhEmBdJryReHnMlluR1O?=
 =?us-ascii?Q?I+xLFLe6D9II55a2pcCZh3KAfShQJTs1oeLKHlDQ4XPQ/KaeOpVBlkYRl0SZ?=
 =?us-ascii?Q?/5pRg2vkFH7vHSCesjfDdVk/g9gHC0Y8vnr4PIff/JZdjt4ddgSpj5oLklD+?=
 =?us-ascii?Q?JBd8CmTc0H2X63n3h0BT73OtaeqGwXi6T4VYcbp6D8SLUJIgZ4Kj0ZfKBpJN?=
 =?us-ascii?Q?KCSgwDwGAH9I/FrfWXX7auhuXM9YOmGEujAUOuz+m12TaZPmIrrcs47LOg0F?=
 =?us-ascii?Q?aJ4DkokA6arKmMf9X+/cSRVxD9dYLSkFWPEEbJ6SJJMDhxvPhA3G70+wvzS1?=
 =?us-ascii?Q?lJEJYIE2PYvkQJ/0v5HiXhd8SnVT28JZWGBwtakaXU97B6AI9f+Tl7RunAi6?=
 =?us-ascii?Q?tDd0LUkwCzMlai7oNYT62f5Bln1hpYw=3D?=
X-Exchange-RoutingPolicyChecked:
	Imy0VZkviDnEve5551Nbp77ZPEEjsbhJNDyR79lCQEI08fUl2/xHC6u/CUErDDGIo2t7MFYpp7TCINXKigzaYkjzyt1EtNjcgbbvlba374MmvjNuNIevH9TbYw4/Mr15Ol/g7Jfx6lGr6AKl40lCgH3vLz/dHf85a5rvw84DwcLGaAGMCR/flI8TszXJ8rbPapK1xGd/1oXPbUWnW4BsGoj2KnuCOhxL3GNKnWuRccxFC23AgKnuZ/SDQ0CpqAPcVtULflCUghRvNdPWNB92T7zETk6qyonbVq8y7QSX/4S+b5O9keJTcUWCkoWgFPeZbEjkfTEIh+Z/Zx8VgiCHbA==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	nbqCaYMmz3VJl8UZ3GlDNCbBksrg0Lr3tZsiB6P1byYzO73Oq3YPuhcCxxl42XdRT1JCD4NdSepBs3i1JMKJSOGCvR063N1bOoiFDA4Ptyj7pArGcBx+2b/GE8ZzgIppc2IR5Ew09F8comHpwtAxMUhWFm4k25jdAmk9xOHCwzBAaY6XFe/I+9M+HoovfxeZJIRPUP2M0E8qVW18K3sfz8zXedubhRf84Lw2cntyHMVFfwuBi8c21N+mATN/PBXXYkKbeiN4mr44AsIX49FId/ZIX1KMarDGicsIA+8UEe+m/b4IlVZW+RWHa2TWaIHlnlSih1W4YIC9ti9yYekpAgMXvcxA/tIoGrkT7/dPwnIe9dPRc/dXbSj/Cby27rtqj4dMogXaf2vR10gQCc14a/N9kxh6VjKlbM6tytxHEN31GEgL73obM9H0wm71YPN2Rl0/MmOoFuo2SKMRbyy4IgyTakZK5QRhvkNKi6qAE10AFBPYMpEBumoq14ix0rM7P+wkGsHS0+GapiHicg3zaXOpszcqS7A1h02PKzFjuoVc0jWal7xE6hujQShU7NaNfe0lyu8ZW1izmaflWh5v0ByocWVIpKBrrgAtYAYpalc=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55447d04-970f-4a1d-8054-08df54c72c11
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:04:12.8127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8Eu4XLI/JYnOusogZYLw1gx3kHNRH+A6nVK7iG92bmFGsZ36cnO87P+lhiWs4nzgjgC5poyWbSyQ53GpZSiYChA0w3eXOC9WGCqbk9btMyM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6743
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 mlxlogscore=999 suspectscore=0 spamscore=0 malwarescore=0 bulkscore=0
 adultscore=0 lowpriorityscore=0 mlxscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080004
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX+X8JC5o/WcWL
 6CVl1MbRLwM34oqOzAg67z1FoDrPra1lCF6znqdkL0G9VwjlVotxcKv88DFbgwtMZ0soG8yntee
 otOTmrNsTATOp01lDDHWsnuX9zuD2GE8TM7LwsDkT/8aUCai1qGm
X-Proofpoint-GUID: hkTiRK_-nxK-D1d6N5NE9J3156ECuXXj
X-Authority-Analysis: v=2.4 cv=P/uvFSAu c=1 sm=1 tr=0 ts=6b175791 b=1 cx=c_pps
 a=qoll8+KPOyaMroiJ2sR5sw==:117 a=qoll8+KPOyaMroiJ2sR5sw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=BqU2WV_vvsyTyxaotp0D:22 a=yPCof4ZbAAAA:8 a=TammeE2LzjvQvUGm6qsA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12101
X-Proofpoint-ORIG-GUID: hkTiRK_-nxK-D1d6N5NE9J3156ECuXXj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX1eMDZvqym9oJ
 8HO2ptcdizi5U+Y9kte4mF6T1G1lFldtiLGbQWaIgY0Ya53GSFQOmhK31B7aG7NQ9HP3M4yiS5T
 S0vW6zwIZWm2vDGF2PLQBCD3blAlCbPLVq5PeKR80CUKagfISxf1UBbDiCBnJ75GElbM6I+ABEx
 7RBiuhG7A1V++EcMtoFRqazb6wSEbIyy8gznaVkbE2NW2/77PaV5Kx6AXTr/5NT5IqgloUD+EkZ
 J0pJtLPcNkDZwL548VFy0mpynrpadSLgcqhhRT7Ddtlg7xbB0tfcEQ9fr8aVYD9v215jRf41vkq
 GwKTYbCTnZLBrkOHwZ11F7+r0Y6uACVqfa1oeZz1flpYFt57B8V1jnY8v0tXa21KhHDzeTvtl7N
 bTRpi4CCPdJnpRvdLu2DcPlxZ4Viz2L5oirFpP1Z2UKq9S/Yl22xqgYRxj+VM9mbUyR0xMvpL6L
 GALlbC21Vl+Iu+ioKBPpa2q9mkLpQeGczb2hDYIE=

The compiler may merge constants, such that two variables in an ro data
section may share the same offset. The BTF verifier rejects this BTF,
even though it represents valid and correct variables. Relax the check:
when a section's name starts with ".ro", allow overlap and disable
checking the sum of the variable sizes. This ensures that existing
percpu BTF retains the check, but new rodata sections will not.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 kernel/bpf/btf.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 104f936e28f4f..e5debed991863 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -5359,6 +5359,7 @@ static s32 btf_datasec_check_meta(struct btf_verifier_env *env,
 	const struct btf_var_secinfo *vsi;
 	u64 last_vsi_end_off = 0, sum = 0;
 	u32 i, meta_needed;
+	bool is_ro;
 
 	meta_needed = btf_type_vlen(t) * sizeof(*vsi);
 	if (meta_left < meta_needed) {
@@ -5384,6 +5385,7 @@ static s32 btf_datasec_check_meta(struct btf_verifier_env *env,
 		return -EINVAL;
 	}
 
+	is_ro = strncmp(btf_str_by_offset(env->btf, t->name_off), ".ro", 3) == 0;
 	btf_verifier_log_type(env, t, NULL);
 
 	for_each_vsi(i, t, vsi) {
@@ -5394,7 +5396,12 @@ static s32 btf_datasec_check_meta(struct btf_verifier_env *env,
 			return -EINVAL;
 		}
 
-		if (vsi->offset < last_vsi_end_off || vsi->offset >= t->size) {
+		/*
+		 * Vars may not overlap, except in read-only sections where the
+		 * compiler might alias identical constants.
+		 */
+		if ((!is_ro && vsi->offset < last_vsi_end_off)
+		    || vsi->offset >= t->size) {
 			btf_verifier_log_vsi(env, t, vsi,
 					     "Invalid offset");
 			return -EINVAL;
@@ -5417,7 +5424,7 @@ static s32 btf_datasec_check_meta(struct btf_verifier_env *env,
 		sum += vsi->size;
 	}
 
-	if (t->size < sum) {
+	if (!is_ro && t->size < sum) {
 		btf_verifier_log_type(env, t, "Invalid btf_info size");
 		return -EINVAL;
 	}
-- 
2.52.0

